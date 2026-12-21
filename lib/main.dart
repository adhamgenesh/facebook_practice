import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'widgets.dart';

void main() {
  runApp(const PracticeApp());
}

class PracticeApp extends StatelessWidget {
  const PracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook Practice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: facebookBlue),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const StartScreen(),
    );
  }
}

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  bool showHome = false;
  bool showSplash = true;
  Timer? splashTimer;

  @override
  void initState() {
    super.initState();
    splashTimer = Timer(const Duration(seconds: 1), () {
      if (mounted) setState(() => showSplash = false);
    });
  }

  @override
  void dispose() {
    splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (showSplash) {
      return const Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Center(child: FacebookLogo(size: 100)),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    '∞ Meta',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 24),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    if (showHome) {
      return HomeScreen(onLogout: () => setState(() => showHome = false));
    }
    return LoginScreen(onLogin: () => setState(() => showHome = true));
  }
}
