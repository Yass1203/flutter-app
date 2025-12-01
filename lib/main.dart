import 'package:firebase_core/firebase_core.dart'; // Import Firebase Core
import 'package:flutter/material.dart';

import 'Screns/home.page.dart';
import 'Screns/login.page.dart';
import 'Screns/register.page.dart';
import 'firebase_options.dart'; //Import des options Firebase générées

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Initialise Flutter avant Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // Configuration Firebase
  );
  runApp(const MyApp());
}

// Classe principale de l'application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Application',
      debugShowCheckedModeBanner: false, // Enlève le bandeau DEBUG
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/home': (context) => HomePage(),
        '/register': (context) => RegisterPage(),
      },
    );
  }
}
