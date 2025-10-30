import 'package:flutter/material.dart';
import 'package:learn_provider/cartExample/Cart.dart';
import 'package:provider/provider.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({super.key});

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("checkout")),
      body: Consumer<Cart>(
        builder: (context, cart, child) {
          return ListView.builder(
            itemCount: cart.basketItem.length,
            itemBuilder: (context, i) {
              return Card(
                child: ListTile(
                  title: Text(cart.basketItem[i].name),
                  trailing: IconButton(
                    onPressed: () {
                      cart.remove(cart.basketItem[i]);
                    },
                    icon: Icon(Icons.remove),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
