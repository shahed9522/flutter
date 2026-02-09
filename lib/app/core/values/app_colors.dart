import 'package:flutter/material.dart';

abstract class AppColors {
  static const primary = Color(0xff346bb0);
  static const white = Color(0xffffffff);
  static const orange = Color(0xffe7831c);
  static const green = Color(0xff09964b);
  static const red = Color(0xff891820);

  static const primaryRipple = Color(0x88891820);

  static const black01 = Color(0xFF000000);
  static const white01 = Color(0xFFFFFFFF);
  static const gray01 = Color(0xEEEEEEFF);
  static const gray02 = Color(0xEEB4B4BA);
  static const gray03 = Color(0x990A0202);

  static const red01 = Color(0x93BD0909);
  static const green01 = Color(0x93076714);
  static const yellow01 = Color(0x93F8EF00);
  static const blue01 = Color(0x930051A8);
  static const pink01 = Color(0x93DE32DA);
  static const purple01 = Color(0x934E037C);

  static const linearGradient01 = LinearGradient(
    colors: [
      Color(0xFF496AE1),
      Color(0xFFCE48B1),
    ],
  );

  static const linearGradient02 = LinearGradient(
    begin: Alignment.bottomCenter,
    colors: [
      Colors.black87,
      Colors.black26,
      Colors.transparent,
    ],
    stops: [
      0,
      0.5,
      1.0,
    ],
  );
}
