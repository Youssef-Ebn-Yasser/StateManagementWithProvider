import 'package:flutter/material.dart';
import 'package:learn_provider/cartExample/Cart.dart';
import 'package:learn_provider/cartExample/home.dart';
import 'package:learn_provider/providerOfContext.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        return Cart();
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        debugShowMaterialGrid: false,
        home: HomePage(),
      ),
    );
  }
}
