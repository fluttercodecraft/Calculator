import 'package:flutter/material.dart';
import 'package:calculator_app/constant.dart';

class MyButton extends StatelessWidget {
  final String title;
  final Color buttonColor;
  final VoidCallback onTap;
  final bool isTopButton;

  const MyButton({
    super.key,
    required this.title,
    required this.buttonColor,
    required this.onTap,
    this.isTopButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6), // Slightly reduced padding for better fit
        child: GestureDetector(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: 1, // Keeps the button perfectly square/circular
            child: Container(
              decoration: BoxDecoration(
                color: buttonColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  title,
                  style: isTopButton ? topButtonTextStyle : buttonTextStyle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}