import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

     Timer(
       const Duration(seconds: 3),
           () {
        Navigator.pushReplacement(
         context,
          MaterialPageRoute(
            builder: (context) => const LoginScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          width: double.infinity,
          height: double.infinity,

          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color (0xFFFFF8E1),Color(0xFFFFF3CD)]
            )
          ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/grocery_splash.png",
              width: 300,
            ),
            const SizedBox(height: 30,),
             Text(
                "E Grocery Store",
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight(1000),
                color: Colors.green.shade800,
              ),
            ),
            const Text(
              "Happy to serve you fresh grocery",
              style: TextStyle(
                fontWeight: FontWeight(500),
                fontSize: 20
              ),
            )
          ],
        ),
      ),
    );
  }
}