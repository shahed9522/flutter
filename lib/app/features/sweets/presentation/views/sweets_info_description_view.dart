import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

class SweetsInfoDescriptionView extends StatelessWidget {
  const SweetsInfoDescriptionView({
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
        'Nice sweet description description description description description description description description description description description description description description description description description description description description description description description description description ',
        style: TextStyle(
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w500,
          color: AppColors.black01,
        ),
      ),
    );
  }
}
