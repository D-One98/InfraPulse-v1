import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:firebase_core/firebase_core.dart'; // TODO: Uncomment after Firebase setup

import 'mobile/auth/splash_screen.dart';
import 'web/web_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(); // TODO: Uncomment when Firebase config is ready
  runApp(const InfraPulseApp());
}

class InfraPulseApp extends StatelessWidget {
  const InfraPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'V.A.U.L.T. InfraPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE0E5EC), // Neumorphic Base Color
        primarySwatch: Colors.blueGrey,
      ),
      // Yahan Magic Hota Hai: kIsWeb detect karta hai platform
      home: kIsWeb ? const WebDashboard() : const SplashScreen(),
    );
  }
}
