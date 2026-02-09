import 'app_icon_widget.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';

class AppCircleButtonWidget extends StatelessWidget {
  final IconData iconData;
  final Color iconColor;
  final double iconSize;
  final void Function() onPressed;
  final Color backgroundColor;
  final double? backgroundSize;

  const AppCircleButtonWidget({
    Key? key,
    required this.iconData,
    this.iconColor = AppColors.black01,
    this.iconSize = AppDimensions.iconSize30,
    required this.onPressed,
    this.backgroundColor = AppColors.gray01,
    this.backgroundSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context,) {
    return Container(
      width: backgroundSize,
      height: backgroundSize,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Center(
          child: AppIconWidget(
            iconData: iconData,
            size: iconSize,
            color: iconColor,
          ),
        ),
        iconSize: iconSize,
        onPressed: onPressed,
      ),
    );
  }
}
