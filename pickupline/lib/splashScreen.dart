import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pickupline/feature/All/Screen/pickup_screen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>PickupScreen()));
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          
          image: DecorationImage(image: AssetImage("assets/bg.png"),fit: BoxFit.cover)
        ),
        child: Center(child: Image.asset("assets/lv.png",height: 200,width: 200,),),
      ),
    );
  }
}