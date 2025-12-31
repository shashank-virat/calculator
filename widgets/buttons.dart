import 'package:calculator/main.dart';
import 'package:calculator/provider/cal_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Button1 extends StatelessWidget {
  const Button1({super.key, required this.label, required this.textcolor});
  final String label;
  final Color textcolor;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<CalculatorProvider>(
        context,
        listen: false,
      ).setvalue(label),
      child: Material(
        elevation: 3,
        borderRadius: BorderRadius.circular(50),
        child: CircleAvatar(
          radius: 36,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: textcolor,
            ),
          ),
        ),
      ),
    );
  }
}
