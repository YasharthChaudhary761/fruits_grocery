import 'dart:ffi';

import 'package:e_grocery_store/models/fruits.dart';
import 'package:flutter/material.dart';

class GroceryTile extends StatelessWidget {
  void Function()? onTap;
  Fruits fruits;
  GroceryTile({super.key, required this.fruits, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 25, bottom: 15),
      width: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 35),
          // fruit pics
          Image.asset(fruits.imagePath, height: 120),
          // description
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              fruits.description,
              style: TextStyle(color: Colors.black),
            ),
          ),
          // price+ details
          Padding(
            padding: const EdgeInsets.only(left: 25, bottom: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fruits.name,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      fruits.price,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade800,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                    ),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          // button to add to car
        ],
      ),
    );
  }
}
