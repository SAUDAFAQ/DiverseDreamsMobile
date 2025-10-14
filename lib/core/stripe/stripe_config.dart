// Stripe Configuration
class StripeConfig {
  // Stripe Publishable Key (LIVE MODE)
  // Get this from: https://dashboard.stripe.com/apikeys
  static const String publishableKey = 'pk_live_51Q2VwvRqXkQdsATZWS6hSdF9IgyoX0yvw5GYOIt0A58qVtBksQdZh4IQ2HnvCpBbwilKifDlnbbspBVj8bjz0KVe00A9AZtwm0';
  
  // Stripe API version
  static const String apiVersion = '2024-11-20.acacia';
  
  // Merchant display name
  static const String merchantDisplayName = 'Diverse Dreams';
  
  // Currency
  static const String currency = 'eur'; // Live mode uses EUR
  
  
  static const Map<String, SubscriptionPlan> plans = {
    'free': SubscriptionPlan(
      id: 'free',
      name: 'Free Plan',
      priceId: '', // No price ID for free plan
      amount: 0,
      interval: 'month',
      features: [
        'Have stories created with your child as the main protagonist',
        'Have stories created specifically to represent your child\'s background',
        '3 free credits on signup.',
      ],
    ),
    'starter': SubscriptionPlan(
      id: 'starter',
      name: 'Starter Plan',
      priceId: 'price_1Qo2sTRqXkQdsATZ3RPyCbMT',
      amount: 499, // €4.99
      interval: 'week',
      features: [
        'Personalized stories featuring your child as the main protagonist',
        'Custom-made stories specifically represent your child\'s background',
        'Enjoy up to 10 new and exciting stories every week.',
        'Engage fun and interactive quizzes related to your stories',
      ],
    ),
    'bookworm': SubscriptionPlan(
      id: 'bookworm',
      name: 'Bookworm Plan',
      priceId: 'price_1QfKDTRqXkQdsATZQJXS1en3',
      amount: 1199, // €11.99
      interval: 'month',
      features: [
        'Personalized stories featuring your child as the main protagonist',
        'Custom-made stories specifically represent your child\'s background',
        'Enjoy up to 25 new and exciting stories every month.',
        'Engage fun and interactive quizzes related to your stories',
        'Experience storytelling with automatic narration feature',
      ],
    ),
  };
  
}

class SubscriptionPlan {
  final String id;
  final String name;
  final String priceId;
  final int amount; // Amount in cents
  final String interval; // 'month' or 'year'
  final List<String> features;

  const SubscriptionPlan({
    required this.id,
    required this.name,
    required this.priceId,
    required this.amount,
    required this.interval,
    required this.features,
  });

  // Convert amount from cents to euros
  double get amountInEuros => amount / 100.0;

  // Format amount as currency string
  String get formattedAmount {
    if (amount == 0) return 'Free';
    final price = '€${amountInEuros.toStringAsFixed(2)}';
    return interval == 'week' ? price : price;
  }
  
  // Get interval display text
  String get intervalDisplay {
    if (amount == 0) return 'per month';
    return interval == 'week' ? 'per week' : 'per month';
  }
}

