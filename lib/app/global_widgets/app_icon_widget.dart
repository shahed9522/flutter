import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';

class AppIconWidget extends StatelessWidget {
  final IconData iconData;
  final Color color;
  final double size;
  final void Function()? onTap;

  const AppIconWidget({
    Key? key,
    required this.iconData,
    this.color = AppColors.gray03,
    this.size = AppDimensions.iconSize24,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(
    BuildContext context,
  ) {
    return InkWell(
      onTap: onTap,
      child: Icon(
        iconData,
        color: color,
        size: size,
      ),
    );
  }
}
