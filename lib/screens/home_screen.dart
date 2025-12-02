import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripeTestPayment extends StatefulWidget {
  @override
  _StripeTestPaymentState createState() => _StripeTestPaymentState();
}

class _StripeTestPaymentState extends State<StripeTestPayment> {
  Future<void> startTestPayment() async {
    try {
      // Stripe test API directly use karenge (allowed for test mode)
      final response = await http.post(
        Uri.parse("https://api.stripe.com/v1/payment_intents"),
        headers: {
          "Authorization": "Bearer sk_test_xxxxxxxxxxxxx", // test secret
        },
        body: {
          "amount": "10000", // ₹100
          "currency": "inr",
          "automatic_payment_methods[enabled]": "true",
        },
      );

      final json = jsonDecode(response.body);
      final clientSecret = json['client_secret'];

      // Payment sheet init
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: "Test Store",
        ),
      );

      // Open payment sheet
      await Stripe.instance.presentPaymentSheet();

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Test Payment Success")));
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Payment Failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stripe Test Payment")),
      body: Center(
        child: ElevatedButton(
          onPressed: startTestPayment,
          child: Text("Pay ₹100 (Test Mode)"),
        ),
      ),
    );
  }
}
