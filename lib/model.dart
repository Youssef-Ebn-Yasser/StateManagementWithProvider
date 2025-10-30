import 'package:flutter/material.dart';

class Model extends ChangeNotifier {
  String Valu01 = "value before change";

  get ShowOne => Valu01;

  changeValu01() {
    Valu01 = Valu01 == "value before change"
        ? "value 01 after chaneg"
        : "value before change";
    notifyListeners(); // do rebuild for all Consumers of Model
  }
}
