import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:calculator/provider/cal_provider.dart';
import 'package:calculator/widgets/textfield.dart';
import 'package:calculator/screens/widgets_data.dart';
import 'package:calculator/widgets/cal_button.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    const EdgeInsets contentPadding = EdgeInsets.symmetric(
      horizontal: 25,
      vertical: 30,
    );

    const BoxDecoration containerDecoration = BoxDecoration(
      color: Color.fromARGB(255, 50, 50, 50),
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    );

    return Consumer<CalculatorProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: const Text('Calculator App'),
            backgroundColor: Colors.black,
            centerTitle: true,
          ),
          body: Column(
            children: [
              CustomTextField(controller: provider.compController),
              const Spacer(),
              Container(
                height: screenHeight * 0.6,
                width: double.infinity,
                padding: contentPadding,
                decoration: containerDecoration,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(4, (i) => buttonList[i]),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(4, (i) => buttonList[i + 4]),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(4, (i) => buttonList[i + 8]),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  3,
                                  (i) => buttonList[i + 12],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  3,
                                  (i) => buttonList[i + 15],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 15),
                        const CalculateButton(),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
