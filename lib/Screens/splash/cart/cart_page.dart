import 'package:e_grocery_store/models/cart.dart';
import 'package:e_grocery_store/models/fruits.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/cart_item.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "My cart",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: value.getUserCart().length,
                itemBuilder: (context, index) {
                  // get fruits
                  Fruits individualFruit = value.getUserCart()[index];
                  // return cart item
                  return CartItem(fruits: individualFruit);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
