class StripeService {

  static Future<Map<String, dynamic>> createPaymentIntent({
    required String amount,
    required String currency,
  }) async {
    try {

      return {
        'clientSecret': 'demo_client_secret',
        'id': 'demo_payment_intent_id',
      };
    } catch (e) {
      throw Exception('Error creating payment intent: $e');
    }
  }
}
