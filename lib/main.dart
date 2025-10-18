import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rafuel/firebase_options.dart';
import 'package:rafuel/screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RA Fuel',
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
