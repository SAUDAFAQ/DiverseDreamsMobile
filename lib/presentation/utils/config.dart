import 'package:flutter_dotenv/flutter_dotenv.dart';

// Stripe URLs
const String stripePaymentUrl =
    'https://buy.stripe.com/4gw03P1sqd9daDS288';

const String openAiSpeechUrl = 'https://api.openai.com/v1/audio/speech';

const String stripeSubscriptionUrl =
    'https://buy.stripe.com/dR66prekX5rOeSA288';

const String stripeChechoutUrl = 'https://checkout.stripe.com/pay/';

// Product IDs
const String printBookProductId = 'prod_RKZTMCBpg3PkL1';

const String storyGeneratorProductId = 'prod_RYR5HZGf5lh1m7';

const String starterPlanProductId = 'prod_RhRmnxot1Eryu5';

const String bookwormPlanProductId = 'prod_RYR5HZGf5lh1m7';

// API Keys - loaded from .env file
String get openApiKey => dotenv.env['OPENAI_API_KEY'] ?? '';

String get azureOpenAiKey => dotenv.env['AZURE_OPENAI_KEY'] ?? '';

String get azureOpenAiEndpoint => dotenv.env['AZURE_OPENAI_ENDPOINT'] ?? 'https://ai-ahmet5046ai291561143014.openai.azure.com/';
