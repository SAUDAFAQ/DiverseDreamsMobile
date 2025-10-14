/**
 * Firebase Cloud Functions for Stripe Integration
 */

const functions = require("firebase-functions");
const admin = require("firebase-admin");
const stripe = require("stripe")(functions.config().stripe.secret_key);

// Initialize Firebase Admin if not already initialized
if (!admin.apps.length) {
  admin.initializeApp();
}

const db = admin.firestore();

/**
 * Create a Stripe customer or get existing one
 */
async function getOrCreateCustomer(userId, email) {
  // Check if customer already exists in Firestore
  const userDoc = await db.collection("users").doc(userId).get();

  if (userDoc.exists && userDoc.data().stripeCustomerId) {
    const existingCustomerId = userDoc.data().stripeCustomerId;
    
    // Try to retrieve the customer from Stripe to verify it exists in current mode
    try {
      await stripe.customers.retrieve(existingCustomerId);
      return existingCustomerId;
    } catch (error) {
      // Customer doesn't exist in current mode (test/live mismatch), create new one
    }
  }

  // Create new Stripe customer
  const customer = await stripe.customers.create({
    email: email,
    metadata: {
      firebaseUID: userId,
    },
  });

  // Save customer ID to Firestore
  await db.collection("users").doc(userId).set({
    stripeCustomerId: customer.id,
    email: email,
  }, {merge: true});

  return customer.id;
}

/**
 * Create a subscription setup intent
 */
exports.createStripeSubscription = functions.https.onCall(async (data, context) => {
  try {
    // Check authentication
    if (!context.auth) {
      throw new functions.https.HttpsError(
          "unauthenticated",
          "User must be authenticated",
      );
    }

    const {priceId, planId, userId, email} = data;

    if (!priceId || !planId) {
      throw new functions.https.HttpsError(
          "invalid-argument",
          "Missing required parameters",
      );
    }

    // Verify the price exists
    try {
      await stripe.prices.retrieve(priceId);
    } catch (error) {
      throw new functions.https.HttpsError(
          "invalid-argument",
          "Price not found or invalid: " + error.message,
      );
    }

    // Get or create Stripe customer
    const customerId = await getOrCreateCustomer(userId, email);

    // Create ephemeral key for the customer
    const ephemeralKey = await stripe.ephemeralKeys.create(
        {customer: customerId},
        {apiVersion: "2024-11-20.acacia"},
    );

    // Create setup intent to collect payment method
    const setupIntent = await stripe.setupIntents.create({
      customer: customerId,
      payment_method_types: ["card"],
      usage: "off_session",
      metadata: {
        firebaseUID: userId,
        planId: planId,
      },
    });

    // Return setup intent for mobile payment sheet
    return {
      setupIntentId: setupIntent.id,
      clientSecret: setupIntent.client_secret,
      customer: customerId,
      ephemeralKey: ephemeralKey.secret,
      priceId: priceId,
      planId: planId,
      userId: userId,
    };
  } catch (error) {
    throw new functions.https.HttpsError(
        "internal",
        error.message || "Failed to create setup intent",
    );
  }
});

/**
 * Create subscription after payment method is collected
 */
exports.createSubscriptionWithPaymentMethod = functions.https.onCall(async (data, context) => {
  try {
    // Check authentication
    if (!context.auth) {
      throw new functions.https.HttpsError(
          "unauthenticated",
          "User must be authenticated",
      );
    }

    const {setupIntentId, priceId, planId, userId, email} = data;

    if (!setupIntentId || !priceId || !planId) {
      throw new functions.https.HttpsError(
          "invalid-argument",
          "Missing required parameters",
      );
    }

    // Get or create Stripe customer
    const customerId = await getOrCreateCustomer(userId, email);

    // Retrieve the setup intent to get the payment method
    const setupIntent = await stripe.setupIntents.retrieve(setupIntentId);
    
    if (setupIntent.status !== 'succeeded') {
      throw new functions.https.HttpsError(
          "failed-precondition",
          "Setup intent not completed successfully",
      );
    }

    const paymentMethodId = setupIntent.payment_method;

    // Create subscription with the collected payment method
    const subscription = await stripe.subscriptions.create({
      customer: customerId,
      items: [{price: priceId}],
      default_payment_method: paymentMethodId,
      metadata: {
        firebaseUID: userId,
        planId: planId,
      },
    });

    // Save subscription to Firestore
    const subscriptionData = {
      userId: userId,
      customerId: customerId,
      subscriptionId: subscription.id,
      priceId: priceId,
      planId: planId,
      status: subscription.status,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    };

    // Only add period fields if they exist
    if (subscription.current_period_start) {
      subscriptionData.currentPeriodStart = subscription.current_period_start;
    }
    if (subscription.current_period_end) {
      subscriptionData.currentPeriodEnd = subscription.current_period_end;
    }

    await db.collection("subscriptions").doc(subscription.id).set(subscriptionData);

    // Determine credits based on plan
    const planCredits = {
      'free': 5,         // 5 stories per month
      'starter': 10,     // 10 stories per week
      'bookworm': 25,    // 25 stories per month
    };
    
    const creditsToAdd = planCredits[planId] || 10; // Default to 10 if plan not found

    // Get current credits from user document
    const userRef = db.collection("users").doc(userId);
    const userDoc = await userRef.get();
    const currentCredits = userDoc.exists && userDoc.get('subscription.credits') 
      ? userDoc.get('subscription.credits') 
      : 0;
    
    const newCredits = currentCredits + creditsToAdd;

    // Update user document with subscription and credits
    await userRef.set({
      subscriptionId: subscription.id,
      planId: planId,
      subscriptionStatus: subscription.status,
      subscription: {
        credits: newCredits,
        subscriptionType: planId,
        customerId: customerId,
        productId: priceId,
        status: 'active',
        lastCreditUpdate: admin.firestore.FieldValue.serverTimestamp(),
      },
    }, {merge: true});

    return {
      subscriptionId: subscription.id,
      status: subscription.status,
      creditsAdded: creditsToAdd,
      success: true,
    };
  } catch (error) {
    throw new functions.https.HttpsError(
        "internal",
        error.message || "Failed to create subscription",
    );
  }
});

/**
 * Create a one-time payment intent
 */
exports.createStripePaymentIntent = functions.https.onCall(async (data, context) => {
  try {
    // Check authentication
    if (!context.auth) {
      throw new functions.https.HttpsError(
          "unauthenticated",
          "User must be authenticated",
      );
    }

    const {amount, currency, description, userId, email, metadata} = data;

    if (!amount || !currency) {
      throw new functions.https.HttpsError(
          "invalid-argument",
          "Missing required parameters",
      );
    }

    // Get or create Stripe customer
    const customerId = await getOrCreateCustomer(userId, email);

    // Create payment intent
    const paymentIntent = await stripe.paymentIntents.create({
      amount: amount,
      currency: currency,
      customer: customerId,
      description: description,
      metadata: {
        firebaseUID: userId,
        ...metadata,
      },
      automatic_payment_methods: {
        enabled: true,
      },
    });

    // Create ephemeral key
    const ephemeralKey = await stripe.ephemeralKeys.create(
        {customer: customerId},
        {apiVersion: "2024-11-20.acacia"},
    );

    // Save payment record to Firestore
    await db.collection("payments").doc(paymentIntent.id).set({
      userId: userId,
      customerId: customerId,
      paymentIntentId: paymentIntent.id,
      amount: amount,
      currency: currency,
      description: description,
      status: paymentIntent.status,
      metadata: metadata,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return {
      paymentIntentId: paymentIntent.id,
      clientSecret: paymentIntent.client_secret,
      ephemeralKey: ephemeralKey.secret,
      customer: customerId,
    };
  } catch (error) {
    throw new functions.https.HttpsError(
        "internal",
        error.message || "Failed to create payment intent",
    );
  }
});

/**
 * Cancel a subscription
 */
exports.cancelStripeSubscription = functions.https.onCall(async (data, context) => {
  try {
    // Check authentication
    if (!context.auth) {
      throw new functions.https.HttpsError(
          "unauthenticated",
          "User must be authenticated",
      );
    }

    const {subscriptionId, userId} = data;

    if (!subscriptionId) {
      throw new functions.https.HttpsError(
          "invalid-argument",
          "Missing subscription ID",
      );
    }

    // Cancel subscription at period end
    const subscription = await stripe.subscriptions.update(subscriptionId, {
      cancel_at_period_end: true,
    });

    // Update Firestore
    await db.collection("subscriptions").doc(subscriptionId).update({
      cancelAtPeriodEnd: true,
      canceledAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    await db.collection("users").doc(userId).update({
      subscriptionStatus: "canceling",
    });

    return {
      success: true,
      subscription: subscription,
    };
  } catch (error) {
    throw new functions.https.HttpsError(
        "internal",
        error.message || "Failed to cancel subscription",
    );
  }
});

/**
 * Get user's subscriptions
 */
exports.getStripeSubscriptions = functions.https.onCall(async (data, context) => {
  try {
    // Check authentication
    if (!context.auth) {
      throw new functions.https.HttpsError(
          "unauthenticated",
          "User must be authenticated",
      );
    }

    const {userId} = data;

    // Get subscriptions from Firestore
    const subscriptionsSnapshot = await db
        .collection("subscriptions")
        .where("userId", "==", userId)
        .get();

    const subscriptions = [];
    subscriptionsSnapshot.forEach((doc) => {
      subscriptions.push({
        id: doc.id,
        ...doc.data(),
      });
    });

    return {
      subscriptions: subscriptions,
    };
  } catch (error) {
    throw new functions.https.HttpsError(
        "internal",
        error.message || "Failed to get subscriptions",
    );
  }
});

/**
 * Stripe webhook handler
 */
exports.stripeWebhook = functions.https.onRequest(async (req, res) => {
  const sig = req.headers["stripe-signature"];
  const webhookSecret = functions.config().stripe.webhook_secret;

  let event;

  try {
    event = stripe.webhooks.constructEvent(req.rawBody, sig, webhookSecret);
  } catch (err) {
    return res.status(400).send(`Webhook Error: ${err.message}`);
  }

  try {
    switch (event.type) {
      case "payment_intent.succeeded":
        await handlePaymentIntentSucceeded(event.data.object);
        break;

      case "payment_intent.payment_failed":
        await handlePaymentIntentFailed(event.data.object);
        break;

      case "customer.subscription.created":
      case "customer.subscription.updated":
        await handleSubscriptionUpdate(event.data.object);
        break;

      case "customer.subscription.deleted":
        await handleSubscriptionDeleted(event.data.object);
        break;

      case "invoice.payment_succeeded":
        await handleInvoicePaymentSucceeded(event.data.object);
        break;

      case "invoice.payment_failed":
        await handleInvoicePaymentFailed(event.data.object);
        break;

      default:
        break;
    }

    res.json({received: true});
  } catch (error) {
    res.status(500).send("Webhook handler failed");
  }
});

/**
 * Webhook handlers
 */
async function handlePaymentIntentSucceeded(paymentIntent) {
  await db.collection("payments").doc(paymentIntent.id).update({
    status: "succeeded",
    succeededAt: admin.firestore.FieldValue.serverTimestamp(),
  });
}

async function handlePaymentIntentFailed(paymentIntent) {
  await db.collection("payments").doc(paymentIntent.id).update({
    status: "failed",
    failedAt: admin.firestore.FieldValue.serverTimestamp(),
    failureReason: paymentIntent.last_payment_error && paymentIntent.last_payment_error.message,
  });
}

async function handleSubscriptionUpdate(subscription) {
  const userId = subscription.metadata.firebaseUID;

  await db.collection("subscriptions").doc(subscription.id).set({
    userId: userId,
    customerId: subscription.customer,
    subscriptionId: subscription.id,
    status: subscription.status,
    currentPeriodStart: subscription.current_period_start,
    currentPeriodEnd: subscription.current_period_end,
    cancelAtPeriodEnd: subscription.cancel_at_period_end,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  }, {merge: true});

  if (userId) {
    await db.collection("users").doc(userId).update({
      subscriptionStatus: subscription.status,
    });
  }
}

async function handleSubscriptionDeleted(subscription) {
  const userId = subscription.metadata.firebaseUID;

  await db.collection("subscriptions").doc(subscription.id).update({
    status: "canceled",
    canceledAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  if (userId) {
    await db.collection("users").doc(userId).update({
      subscriptionStatus: "canceled",
      subscriptionId: admin.firestore.FieldValue.delete(),
      planId: admin.firestore.FieldValue.delete(),
    });
  }
}

async function handleInvoicePaymentSucceeded(invoice) {
  if (invoice.subscription) {
    const subscription = await stripe.subscriptions.retrieve(invoice.subscription);
    await handleSubscriptionUpdate(subscription);
    
    // Renew credits for the new billing period
    const userId = subscription.metadata.firebaseUID;
    const planId = subscription.metadata.planId;
    
    if (userId && planId) {
      const planCredits = {
        'free': 5,
        'starter': 10,
        'bookworm': 25,
      };
      
      const creditsToAdd = planCredits[planId] || 10;
      
      // Get current credits and add new credits for the billing period
      const userRef = db.collection("users").doc(userId);
      const userDoc = await userRef.get();
      const currentCredits = userDoc.exists && userDoc.get('subscription.credits') 
        ? userDoc.get('subscription.credits') 
        : 0;
      
      const newCredits = currentCredits + creditsToAdd;
      
      // Update credits for monthly renewal
      await userRef.update({
        'subscription.credits': newCredits,
        'subscription.lastCreditUpdate': admin.firestore.FieldValue.serverTimestamp(),
      });
    }
  }
}

async function handleInvoicePaymentFailed(invoice) {
  const userId = invoice.metadata && invoice.metadata.firebaseUID;
  if (userId) {
    await db.collection("users").doc(userId).update({
      paymentFailed: true,
      lastPaymentFailure: admin.firestore.FieldValue.serverTimestamp(),
    });
  }
}
