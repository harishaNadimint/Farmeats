import 'dart:convert';
import 'package:farmeats/screens/forgot_password.dart';
import 'package:farmeats/screens/register.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';





class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  bool isCheckingLogin = true;

  @override
  void initState() {
    super.initState();
    checkLogin();
  }


  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      setState(() {
        isCheckingLogin = false;
      });
    }
  }

  Future<void> loginUser() async {
//     setState(() => isLoading = true);

//     final url = Uri.parse("https://sowlab.com/assignment/user/login");

//     try {
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "email": emailController.text.trim(),
//           "password": passwordController.text.trim(),
//           "role": "farmer",
//             "device_token": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",
//   "type": "email",
//   "social_id": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx"
//         }),
//       );

//       final data = jsonDecode(response.body);

//       if (response.statusCode == 200 && data['success'] == true) {
//         String token = data['token'];

//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('token', token);

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Login Successful")),
//         );
// print(token);
//         // Navigate to next screen
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(data['message'] ?? "Login failed")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     }

//     setState(() => isLoading = false);
//   

    setState(() => isLoading = true);

    final url = Uri.parse("https://sowlab.com/assignment/user/login");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
           "role": "farmer",
            "device_token": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",
   "type": "email",
   "social_id": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx"
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        String token = data['token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login Successful")),
        );

        // Navigate to Dashboard
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? "Login failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => isLoading = false);
  }

  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not launch URL')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isCheckingLogin) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5EDEB),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("FarmerEats", style: TextStyle(fontSize: 14, color: Colors.grey)),
                const SizedBox(height: 20),
                const Text("Welcome back!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text("New here? "),
                    GestureDetector(
                      onTap: () {
                        // Navigate to registration screen
                       Navigator.push(context, MaterialPageRoute(builder: (_) => const Step1Page()));
                      },
                      child: const Text("Create account", style: TextStyle(color: Color(0xFFE76F51))),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Email Address",
                    prefixIcon: const Icon(Icons.email_outlined),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 16),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffix: InkWell(
  onTap: () {
    // handle forgot password tap
      Navigator.push(context, MaterialPageRoute(builder: (_) => ForgotPasswordScreen()));
  },
  child: const Padding(
    padding: EdgeInsets.only(right: 12),
    child: Text(
      "Forgot?",
      style: TextStyle(color: Color(0xFFE76F51)),
    ),
  ),
),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : loginUser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE76F51),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Login"),
                  ),
                ),

                const SizedBox(height: 20),
                const Center(child: Text("or login with")),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children:  [
                   IconButton(
                      onPressed: () {
                        // handle Google login
                        openUrl("https://accounts.google.com/signin");
                      },
                      icon: Icon(
                        Icons.g_mobiledata,
                        size: 24,
                        color: const Color(0xFFDB4437),
                      ),
                      //Image.asset("assets/google.png", width: 24, height: 24),
                    ),
                    IconButton(
                      onPressed: () {
                        // handle Apple login
                        openUrl("https://appleid.apple.com/auth/authorize");
                      },
                      icon: Icon(
                        Icons.apple,
                        size: 24,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        // handle Facebook login
                        openUrl("https://www.facebook.com/login");
                      },
                      icon: Icon(
                        Icons.facebook,
                        size: 24,
                        color: const Color(0xFF1877F2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => logout(context),
          child: const Text("Logout"),
        ),
      ),
    );
  }
}

