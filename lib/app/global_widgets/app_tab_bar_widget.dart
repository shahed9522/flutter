import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_icon_widget.dart';
import 'app_text_widget.dart';

class AppTabBarWidget extends StatelessWidget {
  final List<AppTabBarItem> items;
  final int selectedIndex;
  final void Function(
    int index,
  ) onTap;
  final bool isBottomIndicator;

  const AppTabBarWidget({
    super.key,
    required this.items,
    this.selectedIndex = 0,
    required this.onTap,
    this.isBottomIndicator = false,
  })  : assert(
          items.length >= 2 && items.length <= 5,
          'items.length must be between 2 and 5',
        ),
        assert(
          selectedIndex >= 0 && selectedIndex < items.length,
          'selectedIndex must be between 0 and ${items.length - 1}',
        );

  @override
  Widget build(BuildContext context,) {
    return Container(
      margin: null,
      height: AppDimensions.height60,
      child: Row(
        children: [
          for (var index = 0; index < items.length; ++index)
            Expanded(
              child: _getItemWidget(
                index: index,
                item: items[index],
              ),
            ),
        ],
      ),
    );
  }

  Widget _getItemWidget({
    required int index,
    required AppTabBarItem item,
  }) {
    return InkWell(
      onTap: () {
        onTap(
          index,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: index != selectedIndex
              ? null
              : BorderDirectional(
                  top: isBottomIndicator
                      ? BorderSide.none
                      : const BorderSide(
                          color: AppColors.primary,
                          width: AppDimensions.thickness02,
                        ),
                  bottom: !isBottomIndicator
                      ? BorderSide.none
                      : const BorderSide(
                          color: AppColors.primary,
                          width: AppDimensions.thickness02,
                        ),
                ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            if (item.iconData != null)
              AppIconWidget(
                iconData: item.iconData!,
                color: index == selectedIndex ? AppColors.primary : AppColors.gray02,
                size: AppDimensions.iconSize24,
              ),

            // Text
            if (item.text != null)
              AppTextWidget(
                text: item.text!,
                maxLines: 1,
                style: TextStyle(
                  color: index == selectedIndex ? AppColors.primary : AppColors.gray02,
                  fontSize: AppDimensions.fontSize12,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class AppTabBarItem {
  final IconData? iconData;
  final String? text;

  const AppTabBarItem({
    this.iconData,
    this.text,
  }) : assert(
          iconData != null || text != null,
          'Must have icon or text',
        );
}
