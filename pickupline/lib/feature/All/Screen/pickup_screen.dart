import 'package:flutter/material.dart';
import 'package:pickupline/feature/All/Screen/category.dart';
import 'package:pickupline/feature/Favorite/Screen/favoritescreen.dart';

class PickupScreen extends StatefulWidget {
  const PickupScreen({super.key});

  @override
  State<PickupScreen> createState() => _PickupScreenState();
}

class _PickupScreenState extends State<PickupScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.pinkAccent,
            child: Stack(
              children: [
                Positioned(
                  left: 40,
                  top: 70,
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            index = 0;
                          });
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'All',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Container(
                              height: 4,
                              width: 24,
                              decoration: BoxDecoration(
                                color:
                                    index == 0
                                        ? Colors.white
                                        : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 20),
                      InkWell(
                        onTap: () {
                          setState(() {
                            index = 1;
                          });
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Favorite',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Container(
                              height: 4,
                              width: 74,
                              decoration: BoxDecoration(
                                color:
                                    index == 1
                                        ? Colors.white
                                        : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 20,
                  bottom: 0,
                  child:
                      index == 0
                          ? Image.asset("assets/1.png", height: 100, width: 100)
                          : SizedBox.shrink(),
                ),
              ],
            ),
          ),
          Expanded(child: index == 0 ? Category() : Favoritescreen()),
        ],
      ),
    );
  }
}
