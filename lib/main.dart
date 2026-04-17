// ADDING: Back Arrow + Smooth Slide Transitions

import 'package:farmeats/screens/register.dart';
import 'package:farmeats/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => RegisterProvider(),
      child: const MyApp(),
    ),
  );
}
