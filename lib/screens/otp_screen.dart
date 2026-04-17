import 'dart:convert';

import 'package:farmeats/screens/ResetPasswordScreen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class OtpScreen extends StatefulWidget {
 // final String mobile;
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otpController = TextEditingController();
  bool isLoading = false;

  Future<void> verifyOtp() async {


if (otpController.text.trim() == "1234") {
  // Navigate to reset password
  Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ResetPasswordScreen(token: otpController.text.trim())),
        );
} else {
  // Show error
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Invalid OTP"))
  );
}

    setState(() => isLoading = true);

    // final url = Uri.parse("https://sowlab.com/assignment/user/verify-otp");

    // try {
    //   final response = await http.post(
    //     url,
    //     headers: {"Content-Type": "application/json"},
    //     body: jsonEncode({
    //       //"mobile": widget.mobile,
    //       "otp": otpController.text.trim(),
    //     }),
    //   );

    //   final data = jsonDecode(response.body);

    //   if (response.statusCode == 200 && data['success'] == true) {
    //     Navigator.push(
    //       context,
    //       MaterialPageRoute(builder: (_) => ResetPasswordScreen(mobile: '',)),
    //     );
    //   } else {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(content: Text(data['message'] ?? "Invalid OTP")),
    //     );
    //   }
    // } catch (e) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text("Error: $e")),
    //   );
    // }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: otpController, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: "Enter OTP")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : verifyOtp,
              child: isLoading ? const CircularProgressIndicator() : const Text("Verify OTP"),
            ),
          ],
        ),
      ),
    );
  }
}
