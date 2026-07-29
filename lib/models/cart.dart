import 'package:e_grocery_store/models/fruits.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class Cart extends ChangeNotifier {
  // list of fruits
  List<Fruits> fruitshop = [
    Fruits(
      name: "Apple",
      price: "Rs. 90",
      imagePath: "assets/images/apple.png",
      description: "Farm fresh guavas right to your door",
    ),
    Fruits(
      name: "Mango",
      price: "Rs.150",
      imagePath: "assets/images/mango.png",
      description: "Farm fresh guavas right to your door",
    ),
    Fruits(
      name: "Strawberry",
      price: "Rs.190",
      imagePath: "assets/images/strawberry.png",
      description: "Farm fresh guavas right to your door",
    ),
    Fruits(
      name: "Watermelon",
      price: "Rs.130",
      imagePath: "assets/images/watermelon.png",
      description: "Farm fresh guavas right to your door",
    ),
    Fruits(
      name: "Bananas",
      price: "Rs.50",
      imagePath: "assets/images/banana.png",
      description: "Farm fresh guavas right to your door",
    ),
  ];

  // list o item in cart

  List<Fruits> userCart = [];

  List<Fruits> getFruitList() {
    return fruitshop;
  }

  // get cart
  List<Fruits> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Fruits fruit) {
    userCart.add(fruit);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Fruits fruit) {
    userCart.remove(fruit);
    notifyListeners();
  }
}
