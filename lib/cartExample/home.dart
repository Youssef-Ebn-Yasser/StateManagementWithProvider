import 'package:flutter/material.dart';
import 'package:learn_provider/cartExample/Cart.dart';
import 'package:learn_provider/cartExample/checkout.dart';
import 'package:learn_provider/cartExample/item.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Item> items = [
    new Item("p01", 98),
    new Item("p02", 21),
    new Item("p03", 98),
    new Item("p04", 22),
    new Item("p05", 56),
    new Item("p06", 65),
    new Item("p07", 98),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home.."),
        backgroundColor: Colors.blueAccent,
        actions: <Widget>[
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.add_shopping_cart),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return CheckOut();
                      },
                    ),
                  );
                },
              ),
              Padding(
                padding: EdgeInsets.all(10),
                child: Consumer<Cart>(
                  builder: (context, cart, child) {
                    return Text("${cart.itemCount}");
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          return Card(
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                return ListTile(
                  title: Text(items[i].name),
                  trailing: IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () {
                      cart.add(items[i]);
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
