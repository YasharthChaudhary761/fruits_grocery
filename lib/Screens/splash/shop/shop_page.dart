import 'package:e_grocery_store/models/cart.dart';
import 'package:e_grocery_store/models/fruits.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/grocery_tile.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  void addFruitToCart(Fruits fruit) {
    Provider.of<Cart>(context, listen: false).addItemToCart(fruit);

    // Alert dialog box for "Successfully added to cart"

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Successfully added"),
        content: Text("Check your cart"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Column(
        children: [
          //Search bar
          Container(
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Search", style: TextStyle(color: Colors.black)),
                Icon(Icons.search),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(35),
            child: Text(
              "Quality Groceries around the corner",
              style: TextStyle(fontSize: 20),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text(
                  "Wonder here",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),

                Text(
                  "See all",
                  style: TextStyle(color: Colors.teal, fontSize: 18),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: value.getFruitList().length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                Fruits fruits = value.getFruitList()[index];
                return GroceryTile(
                  fruits: fruits,
                  onTap: () => addFruitToCart(fruits),
                );
              },
            ),
          ),
          const Padding(
            padding: const EdgeInsets.only(top: 25),
            child: Divider(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
