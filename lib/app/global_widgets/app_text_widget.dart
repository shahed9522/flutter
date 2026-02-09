import 'package:flutter/material.dart';

class AppTextWidget extends StatelessWidget {
  final String text;
  final Color? color;
  final TextStyle? style;
  final TextDirection textDirection;
  final int? maxLines;
  final TextOverflow overflow;

  const AppTextWidget({
    super.key,
    required this.text,
    this.color,
    this.style,
    this.textDirection = TextDirection.ltr,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context,) {
    return Text(
      text,
      style: style ??
          TextStyle(
            color: color,
          ),
      textDirection: textDirection,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
