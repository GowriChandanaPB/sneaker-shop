import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneaker_shop/components/watch_tile.dart';
import 'package:sneaker_shop/models/cart.dart';
import 'package:sneaker_shop/models/watch.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  void addWatchToCart(Watch watch) {
    Provider.of<Cart>(context, listen: false).addItemToCart(watch);

    //alert the user
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title:Text('Successfully added to cart'),
        content: Text('Check your cart'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Column(
        children: [
          //search bar
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [Text('Search Here'), Icon(Icons.search)],
            ),
          ),

          //message
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              'A great watch is more than just a timepiece; its a reflection of ones personality',
              style: TextStyle(color: Colors.grey[800]),
              textAlign: TextAlign.center,
            ),
          ),

          //collections
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 30.0,
              horizontal: 25.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Collections',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                Text(
                  'See all',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 25.0, right: 25),
            child: Divider(color: Colors.white),
          ),

          //const SizedBox(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: 4,
              scrollDirection: Axis.horizontal,

              itemBuilder: (context, index) {
                Watch watch = value.getWatchList()[index];
                return WatchTile(
                  watch: watch,
                  onTap: () => addWatchToCart(watch),
                );
              },
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 25.0, right: 25),
            child: Divider(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
