import 'package:calculator/screens/home_screens.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calculator/provider/cal_provider.dart';

void main() {
  runApp((calculator()));
}

class calculator extends StatelessWidget {
  const calculator({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CalculatorProvider(),
      child: MaterialApp(
        theme: ThemeData.dark(),
        debugShowCheckedModeBanner: false,
        home: Homescreen(),
      ),
    );
  }
}
