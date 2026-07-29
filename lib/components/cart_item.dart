import 'package:e_grocery_store/models/cart.dart';
import 'package:e_grocery_store/models/fruits.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartItem extends StatefulWidget {
  Fruits fruits;
  CartItem({super.key, required this.fruits});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  void removeItemFromCart() {
    Provider.of<Cart>(context, listen: false).removeItemFromCart(widget.fruits);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Image.asset(widget.fruits.imagePath),
        title: Text(widget.fruits.name),
        subtitle: Text(widget.fruits.price),
        trailing: IconButton(
          onPressed: () => removeItemFromCart(),
          icon: Icon(Icons.delete),
        ),
      ),
    );
  }
}
