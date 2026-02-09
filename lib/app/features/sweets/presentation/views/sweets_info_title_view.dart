import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:first_app/app/core/values/app_strings.dart';
import 'package:flutter/material.dart';

class SweetsInfoTitleView extends StatelessWidget {
  const SweetsInfoTitleView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.paddingOrMargin16,
      ),
      child: Text(
        AppStrings.niceSweet,
        style: TextStyle(
          fontSize: AppDimensions.fontSize24,
          fontWeight: FontWeight.bold,
          color: AppColors.black01,
        ),
      ),
    );
  }
}
