import 'package:flutter/material.dart';
import 'package:learn_provider/model.dart';
import 'package:learn_provider/test_provider_of_context_child.dart';
import 'package:provider/provider.dart';

class TestProviderOfContext extends StatefulWidget {
  TestProviderOfContext({super.key});

  @override
  State<TestProviderOfContext> createState() => _TestProviderOfContextState();
}

class _TestProviderOfContextState extends State<TestProviderOfContext> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Model(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Provider", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.redAccent,
        ),
        body: Center(child: TestProviderOfContextChild()),
      ),
    );
  }
}
