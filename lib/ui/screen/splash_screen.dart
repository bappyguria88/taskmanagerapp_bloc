import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../model/user_data.dart';
import 'login_screen.dart';
import 'main_bottom_nav_bar.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Future<void> _checkLogin() async {

    var loginBox = Hive.box('loginData');
    String? token = loginBox.get('token');


    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>token != null ? BottomNavScreen() : LoginScreen(),
      ),
    );
  }

  void initState() {
    _checkLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // Choose your desired background color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            FlutterLogo(size: 100.0), // Replace with your logo
            const SizedBox(height: 24.0),
            const Text(
              'My Awesome App',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16.0),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
