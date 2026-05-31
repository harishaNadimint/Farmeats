import 'dart:convert';

import 'package:farmeats/screens/login_screen.dart';
import 'package:farmeats/screens/splash_screen.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';







// 🔁 Custom Slide Transition
Route slidePage(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, animation, __, child) {
      return SlideTransition(
        position: Tween(begin: const Offset(1, 0), end: Offset.zero)
            .animate(animation),
        child: child,
      );
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF4F4F4)),
      home: const SplashScreen(),
    );
  }
}

// ================= PROVIDER =================
class RegisterProvider extends ChangeNotifier {
  Map<String, dynamic> data = {};

  void set(String k, dynamic v) {
    data[k] = v;
    notifyListeners();
  }

 bool isLoading = false;
String? error;

Future<bool> submit() async {
  isLoading = true;
  error = null;
  notifyListeners();

  try {
    final res = await http.post(
      Uri.parse("https://sowlab.com/assignment/user/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );

    print("-------------------------------hello-----------${jsonEncode(data)}");

debugPrint(jsonEncode(data));
    final responseData = jsonDecode(res.body);

    if (res.statusCode == 200 && responseData["success"] == true) {
      return true;
    } else {
      error = responseData["message"] ?? "Registration failed";
      return false;
    }
  } catch (e) {
    error = e.toString();
    return false;
  } finally {
    isLoading = false;
    notifyListeners();
  }
}
}

// ================= COMMON =================
class AppCard extends StatelessWidget {
  final Widget child;
  final bool showBack;

  const AppCard({super.key, required this.child, this.showBack = false});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 360,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
              ),
              child: child,
            ),
          ),

          // 🔙 Back Arrow
          if (showBack)
            Positioned(
              left: 16,
              top: 10,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            )
        ],
      ),
    );
  }
}

Widget primaryBtn(String text, VoidCallback onTap) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE67E5F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      onPressed: onTap,
      child: Text(text),
    ),
  );
}

Widget input(TextEditingController c, String hint, [TextInputType? inputType]) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: TextField(
      controller: c,
      keyboardType: inputType,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF1F1F1),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    ),
  );
}

Widget stepText(int step) {
  return Align(
    alignment: Alignment.centerLeft,
    child: Text("Signup $step of 4", style: const TextStyle(color: Colors.grey)),
  );
}

Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw 'Could not launch $url';
  }
}

// ================= STEP 1 =================
class Step1Page extends StatelessWidget {
  const Step1Page({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<RegisterProvider>(context);

    final name = TextEditingController();
    final email = TextEditingController();
    final phone = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppCard(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          stepText(1),
          const SizedBox(height: 10),
          const Align(alignment: Alignment.centerLeft, child: Text("Welcome!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),

           Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children:  [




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
                  




          //   CircleAvatar(child:  Icon(Icons.g_mobiledata)),
          //   CircleAvatar(child: Icon(Icons.apple)),
          //   CircleAvatar(child: Icon(Icons.facebook)),
           ]),

          input(name, "Full Name"),
          input(email, "Email Address"),
          input(phone, "Phone Number"),
          input(pass, "Password",TextInputType.visiblePassword),
          const SizedBox(height: 10),
          
              primaryBtn("Continue", () {
                p.set("full_name", name.text);
                p.set("email", email.text);
                p.set("phone", phone.text);
                p.set("password", pass.text);
                p.set("role", "farmer");
                p.set("type", "email");
                p.set("social_id", "");
                p.set("device_token", "test_token");
              
                Navigator.push(context, slidePage(const Step2Page()));
              }),

              SizedBox(height: 10),

              Text("Already have an account?"),
               TextButton(onPressed: () {
                Navigator.push(context, slidePage(const LoginScreen()));
              }, child: Text("Login here"))

              // ElevatedButton(onPressed: () {
              //   Navigator.push(context, slidePage(const LoginScreen()));
              // },
              // style: ElevatedButton.styleFrom(
              //   backgroundColor: Colors.grey.shade300,
              //   foregroundColor: Colors.black,
              //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //   padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
              // ), 
              // child: Text("Login"),
              // )
    
            
          
        ]),
      ),
    );
  }
}

// ================= STEP 2 =================
class Step2Page extends StatelessWidget {
  const Step2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<RegisterProvider>(context);

    final b = TextEditingController();
    final i = TextEditingController();
    final a = TextEditingController();
    final c = TextEditingController();
    final s = TextEditingController();
    final z = TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppCard(
        showBack: true,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          stepText(2),
          const Align(alignment: Alignment.centerLeft, child: Text("Farm Info", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),

          input(b, "Business Name"),
          input(i, "Informal Name"),
          input(a, "Street Address"),
          input(c, "City"),
          input(s, "State"),
          input(z, "Zip Code"),

          primaryBtn("Continue", () {
            p.set("business_name", b.text);
            p.set("informal_name", i.text);
            p.set("address", a.text);
            p.set("city", c.text);
            p.set("state", s.text);
            p.set("zip_code", int.tryParse(z.text));

            Navigator.push(context, slidePage(const Step3Page()));
          })
        ]),
      ),
    );
  }
}

// ================= STEP 3 =================
class Step3Page extends StatefulWidget {
  const Step3Page({super.key});

  @override
  State<Step3Page> createState() => _Step3PageState();
}

class _Step3PageState extends State<Step3Page> {
  final List<String> days = ["mon","tue","wed","thu","fri","sat","sun"];

  final List<String> slots = [
    "8:00am - 10:00am",
    "10:00am - 1:00pm",
    "1:00pm - 4:00pm"
  ];

  // store selection per day
  Map<String, List<String>> allHours = {
    "mon": [],
    "tue": [],
    "wed": [],
    "thu": [],
    "fri": [],
    "sat": [],
    "sun": [],
  };

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<RegisterProvider>(context);

    bool hasAnySlot = allHours.values.any((e) => e.isNotEmpty);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppCard(
        showBack: true,
        child: ListView(
          children: [
            stepText(3),
            const SizedBox(height: 8),
            const Text("Business Hours", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // 🔥 SELECT ALL
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    for (var d in days) {
                      allHours[d] = List.from(slots);
                    }
                  });
                },
                child: const Text("Select All Days"),
              ),
            ),

            // 🔥 DAY ROWS (like your UI)
            ...days.map((day) {
              final selectedSlots = allHours[day]!;

              return Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(day.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),

                        // toggle (on/off day)
                        Switch(
                          value: selectedSlots.isNotEmpty,
                          onChanged: (val) {
                            setState(() {
                              if (!val) {
                                allHours[day] = [];
                              } else {
                                allHours[day] = [slots.first];
                              }
                            });
                          },
                        )
                      ],
                    ),

                    if (selectedSlots.isNotEmpty)
                      Wrap(
                        spacing: 6,
                        children: slots.map((t) {
                          final active = selectedSlots.contains(t);
                          return ChoiceChip(
                            label: Text(t),
                            selected: active,
                            selectedColor: const Color(0xFFE67E5F),
                            onSelected: (_) {
                              setState(() {
                                if (active) {
                                  selectedSlots.remove(t);
                                } else {
                                  selectedSlots.add(t);
                                }
                              });
                            },
                          );
                        }).toList(),
                      )
                  ],
                ),
              );
            }).toList(),

            const SizedBox(height: 10),

            primaryBtn(
              "Continue",
              hasAnySlot
                  ? () {
                      // remove empty days
                      allHours.removeWhere((k, v) => v.isEmpty);
                      p.set("business_hours", allHours);
                      Navigator.push(context, slidePage(const Step4Page()));
                    }
                  : () {},
            )
          ],
        ),
      ),
    );
  }
}







// ================= STEP 4 =================
class Step4Page extends StatelessWidget {
  const Step4Page({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Provider.of<RegisterProvider>(context);

    return Scaffold(
        resizeToAvoidBottomInset: true,
      body: AppCard(
        showBack: true,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          stepText(4),
          const Align(alignment: Alignment.centerLeft, child: Text("Verification", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),

          primaryBtn("Upload PDF", () async {
            final file = await FilePicker.platform.pickFiles();
            if (file != null) {
              p.set("registration_proof", file.files.single.name);
            }
          }),
const SizedBox(height: 10),
         p.isLoading
    ? const CircularProgressIndicator()
    : primaryBtn("Submit", () async {
            final success = await p.submit();
            if (success) {
              Navigator.pushAndRemoveUntil(context, slidePage(const LoginScreen()), (_) => false);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(p.error ?? "Unknown error")));
            }
          })
        ]),
      ),
    );
  }
}

// ================= SUCCESS =================
class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 80),
            SizedBox(height: 10),
            Text("You're all done!", style: TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
