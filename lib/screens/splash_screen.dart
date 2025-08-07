import 'dart:async';

import 'package:flutter/material.dart';
import 'package:movie_app1/screens/bottom_navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => BottomNavigation()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Center(
                  child: SizedBox(
                      height: 130,
                      width: 130,
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset('images/2avii.png')))),
            ],
          )),
    );
  }
}
