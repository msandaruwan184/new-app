import 'dart:convert';

import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripeService {
  StripeService({required this.backendUrl});

  final String backendUrl;

  Future<void> init() async {
    Stripe.publishableKey = 'pk_test_replace_with_real_key';
    Stripe.merchantIdentifier = 'merchant.com.techdash';
    await Stripe.instance.applySettings();
  }

  Future<String> createPaymentIntent({
    required int amount,
    required String currency,
  }) async {
    final response = await http.post(
      Uri.parse('$backendUrl/create-payment-intent'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'amount': amount,
        'currency': currency,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to create payment intent');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data['clientSecret'] as String;
  }

  Future<void> presentPaymentSheet({
    required String clientSecret,
    required String customerId,
    required String ephemeralKey,
  }) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: 'TechDash',
        customerId: customerId,
        customerEphemeralKeySecret: ephemeralKey,
        googlePay: const PaymentSheetGooglePay(
          merchantCountryCode: 'US',
          testEnv: true,
        ),
      ),
    );

    await Stripe.instance.presentPaymentSheet();
  }
}
