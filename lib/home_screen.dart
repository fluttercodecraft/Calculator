import 'package:flutter/material.dart';
import 'package:calculator_app/component/my_button.dart';
import 'package:calculator_app/constant.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String input = "";
  String output = "0";

  double num1 = 0;
  double num2 = 0;
  String operation = "";

  void buttonPressed(String value) {
    setState(() {
      if (value == "AC") {
        input = "";
        output = "0";
        num1 = 0;
        num2 = 0;
        operation = "";
      } else if (value == "+/-") {
        if (input.isNotEmpty) {
          if (input.startsWith("-")) {
            input = input.substring(1);
          } else {
            input = "-$input";
          }
          output = input;
        }
      } else if (value == "%") {
        if (input.isNotEmpty) {
          double result = double.parse(input) / 100;
          input = result.toString();
          output = input;
        }
      } else if (value == "+" ||
          value == "-" ||
          value == "×" ||
          value == "÷") {
        if (input.isNotEmpty) {
          num1 = double.parse(input);
          operation = value;
          input = "";
        }
      } else if (value == "=") {
        if (input.isNotEmpty) {
          num2 = double.parse(input);
          double result = 0;

          switch (operation) {
            case "+":
              result = num1 + num2;
              break;
            case "-":
              result = num1 - num2;
              break;
            case "×":
              result = num1 * num2;
              break;
            case "÷":
              result = num1 / num2;
              break;
          }

          output = result.toString();
          if (output.endsWith(".0")) {
            output = output.substring(0, output.length - 2);
          }
          input = output;
        }
      } else {
        input += value;
        output = input;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              const Spacer(),

              // Calculator Display
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16, bottom: 16),
                  child: Text(
                    output,
                    style: displayTextStyle,
                    maxLines: 1,
                  ),
                ),
              ),

              // Button Grid Area
              Expanded(
                flex: 4, // Increased flex space to give layout breathing room
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Row 1
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(title: "AC", buttonColor: topButtonColor, isTopButton: true, onTap: () => buttonPressed("AC")),
                          MyButton(title: "+/-", buttonColor: topButtonColor, isTopButton: true, onTap: () => buttonPressed("+/-")),
                          MyButton(title: "%", buttonColor: topButtonColor, isTopButton: true, onTap: () => buttonPressed("%")),
                          MyButton(title: "÷", buttonColor: operatorColor, onTap: () => buttonPressed("÷")),
                        ],
                      ),
                    ),

                    // Row 2
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(title: "7", buttonColor: numberColor, onTap: () => buttonPressed("7")),
                          MyButton(title: "8", buttonColor: numberColor, onTap: () => buttonPressed("8")),
                          MyButton(title: "9", buttonColor: numberColor, onTap: () => buttonPressed("9")),
                          MyButton(title: "×", buttonColor: operatorColor, onTap: () => buttonPressed("×")),
                        ],
                      ),
                    ),

                    // Row 3
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(title: "4", buttonColor: numberColor, onTap: () => buttonPressed("4")),
                          MyButton(title: "5", buttonColor: numberColor, onTap: () => buttonPressed("5")),
                          MyButton(title: "6", buttonColor: numberColor, onTap: () => buttonPressed("6")),
                          MyButton(title: "-", buttonColor: operatorColor, onTap: () => buttonPressed("-")),
                        ],
                      ),
                    ),

                    // Row 4
                    Expanded(
                      child: Row(
                        children: [
                          MyButton(title: "1", buttonColor: numberColor, onTap: () => buttonPressed("1")),
                          MyButton(title: "2", buttonColor: numberColor, onTap: () => buttonPressed("2")),
                          MyButton(title: "3", buttonColor: numberColor, onTap: () => buttonPressed("3")),
                          MyButton(title: "+", buttonColor: operatorColor, onTap: () => buttonPressed("+")),
                        ],
                      ),
                    ),

                    // Row 5 (Contains the elongated 0 button)
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: GestureDetector(
                                onTap: () => buttonPressed("0"),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: numberColor,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.only(left: 30),
                                  child: const Text("0", style: buttonTextStyle),
                                ),
                              ),
                            ),
                          ),
                          MyButton(title: ".", buttonColor: numberColor, onTap: () => buttonPressed(".")),
                          MyButton(title: "=", buttonColor: operatorColor, onTap: () => buttonPressed("=")),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}