import 'package:flutter/material.dart';
import 'package:sneaker_shop/models/watch.dart';

class Cart extends ChangeNotifier {
  List<Watch> watchShop = [
    Watch(
      name: 'Rolex Submariner Hulk',
      price: 'Rs.8000',
      imagePath: 'lib/img_sne/images2.jpeg',
      description:
          'An iconic luxury timepiece, the Rolex Submariner Hulk features a striking green dial and bezel. Crafted with precision',
    ),
    Watch(
      name: 'SmartFit Pro X7',
      price: 'Rs.15000',
      imagePath: 'lib/img_sne/images1.jpeg',
      description:
          'Renowned for its toughness, the Casio G-Shock DW5600 is a digital watch built to withstand the harshest conditions.',
    ),

    Watch(
      name: 'Tissot Gentleman Automatic',
      price: 'Rs.9000',
      imagePath: 'lib/img_sne/images4.jpeg',
      description:
          'A classic analog wristwatch with a modern touch, the Tissot Gentleman Automatic showcases a clean black dial and silver indices.',
    ),

    Watch(
      name: 'Casio G-Stock DW5600',
      price: 'Rs.12000',
      imagePath: 'lib/img_sne/images5.jpeg',
      description:
          'Renowned for its toughness, the Casio G-Shock DW5600 is a digital watch built to withstand the harshest conditions.',
    ),
  ];

  // list of items in user cart
  List<Watch> userCart = [];

  //get the list of Shoes for sale
  List<Watch> getWatchList() {
    return watchShop;
  }

  //get cart
  List<Watch> getUserCart() {
    return userCart;
  }

  //add items to cart
  void addItemToCart(Watch watch) {
    userCart.add(watch);
    notifyListeners();
  }

  //remove item from cart
  void removeItemFromCart(Watch watch) {
    userCart.remove(watch);
    notifyListeners();
  }
}
