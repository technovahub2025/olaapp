import 'dart:async';

import 'package:flutter/material.dart';
import 'package:taxiuuse/core/color.dart';
import 'package:taxiuuse/presentation/screen/register.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // wait 3 seconds then move to HomeScreen
    Timer(const Duration(seconds: 3), () {

  Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: splash,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/logotaxi.png')
        ],
        ),
      ),
    );
  }
}
