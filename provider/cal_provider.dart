import 'package:flutter/material.dart';
import 'package:function_tree/function_tree.dart';

class CalculatorProvider extends ChangeNotifier {
  final compController = TextEditingController();

  setvalue(String Value) {
    String str = compController.text;

    switch (Value) {
      case "C":
        compController.clear();
        break;
      case "AC":
        if (str.isNotEmpty) {
          compController.text = str.substring(0, str.length - 1);
        }
        break;
      case "X":
        compController.text = str += "*";
        break;
      case "=":
        compute();
        break;
      default:
        compController.text = str += Value;
    }

    notifyListeners();
  }

  compute() {
    try {
      compController.text = compController.text.interpret().toString();
    } catch (e) {
      compController.text = "Error";
    }
  }

  @override
  void dispose() {
    compController.dispose();
    super.dispose();
  }
}
