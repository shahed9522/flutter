import 'package:flutter/material.dart';

class AppTextFieldWidget extends StatelessWidget {
  final TextEditingController textEditingController;
  final String? hintText;
  final InputDecoration? inputDecoration;
  final bool obscureText;

  const AppTextFieldWidget({
    super.key,
    required this.textEditingController,
    this.hintText,
    this.inputDecoration,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context,) {
    return TextField(
      controller: textEditingController,
      obscureText: obscureText,
      decoration: inputDecoration ??
          InputDecoration(
            filled: true,
            hintText: hintText,
          ),
    );
  }
}
