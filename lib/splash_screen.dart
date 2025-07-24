import 'dart:async';

import 'package:desktop/login_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF004BFE),
      body: Padding(
        padding: const EdgeInsets.all(50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Richard Shop',
                  style: TextStyle(
                    fontSize: 200,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 300),
                Image(
                  image: AssetImage('assets/logo.png'),
                  width: 300,
                  height: 300,
                  fit: BoxFit.fill, // Or BoxFit.cover, BoxFit.contain
                ),
              ],
            ),
            SizedBox(height: 350),
            Text(
              'Buy Now, Pay Easy',
              style: TextStyle(
                fontSize: 100,
                fontFamily: 'Poppins',
                color: Colors.white,
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Richard Shop is a platform that allows you to buy products and pay easy.',
              style: TextStyle(
                fontSize: 50,
                fontFamily: 'Poppins',
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
