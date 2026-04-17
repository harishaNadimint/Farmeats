
import 'package:farmeats/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final phoneController = TextEditingController();
  bool isLoading = false;
Future<void> sendOtp() async {
  setState(() => isLoading = true);

  final url = Uri.parse("https://sowlab.com/assignment/user/forgot-password");

  try {
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "mobile": phoneController.text.trim(),
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    final data = jsonDecode(response.body);



// if (data['success'] == true) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     const SnackBar(content: Text("OTP Sent"))
//   );
//    Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => const OtpScreen()),
//           (route) => false,
//         );
//   // Navigate to OTP screen
// } else {
//   ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(content: Text(data['message']))
//   );
// }



    if (response.statusCode == 200 ) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP Sent")),
      );
      Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const OtpScreen()),
  );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'] ?? "Failed")),
      );
    }
  } catch (e) {
    print("ERROR: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: $e")),
    );
  }

  setState(() => isLoading = false);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(hintText: "Mobile Number"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : sendOtp,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text("Send OTP"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }
}