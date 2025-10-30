import 'package:flutter/material.dart';
import 'package:learn_provider/main.dart';
import 'package:provider/provider.dart';

class TestProvicer extends StatefulWidget {
  TestProvicer({super.key});

  @override
  State<TestProvicer> createState() => _TestProvicerState();
}

class _TestProvicerState extends State<TestProvicer> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Model(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Provider", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.redAccent,
        ),
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 20),

              Selector<Model, String>(
                selector: (context, model) => model.ShowOne,
                builder: (context, value, child) {
                  return Text(value);
                },
              ),

              SizedBox(height: 20),
              Consumer<Model>(
                builder: (context, value, child) {
                  return MaterialButton(
                    onPressed: () {
                      value.changeName();
                    },
                    color: Colors.redAccent,
                    child: Text(
                      "click",
                      style: TextStyle(fontSize: 23, color: Colors.white),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              Selector<Model, String>(
                selector: (context, value) => value.ShowTwo,
                builder: (context, value, child) {
                  return Text(value);
                },
              ),
              SizedBox(height: 20),
              Consumer<Model>(
                builder: (context, model, child) {
                  return MaterialButton(
                    onPressed: () {
                      model.changeValu02();
                    },
                    color: Colors.redAccent,
                    child: Text(
                      "change value 02",
                      style: TextStyle(fontSize: 23, color: Colors.white),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Model extends ChangeNotifier {
  String message = "value 01";

  String Valu02 = "value before change";

  get ShowOne => message;
  get ShowTwo => Valu02;
  changeName() {
    message = message == "first" ? "changed" : "first";
    notifyListeners(); // do rebuild for all Consumers of Model
  }

  changeValu02() {
    Valu02 = Valu02 == "value before change"
        ? "value 02 after chaneg"
        : "value before change";
    notifyListeners(); // do rebuild for all Consumers of Model
  }
}
