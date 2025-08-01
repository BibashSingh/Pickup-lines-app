import 'package:flutter/material.dart';
import 'package:pickupline/feature/All/Screen/pickup_screen.dart';
import 'package:pickupline/splashScreen.dart';

void main(){
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: PickupScreen(),
      home: Splashscreen(),
    );
  }
}