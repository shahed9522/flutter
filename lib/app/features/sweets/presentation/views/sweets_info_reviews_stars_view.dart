import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/global_widgets/app_star_widget.dart';
import 'package:flutter/material.dart';

class SweetsInfoReviewsStarsView extends StatelessWidget {
  const SweetsInfoReviewsStarsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Star
        AppStarWidget(
          isRated: true,
        ),

        // Star
        AppStarWidget(
          isRated: true,
        ),

        // Star
        AppStarWidget(
          isRated: false,
          color: AppColors.gray01,
        ),

        // Star
        AppStarWidget(
          isRated: false,
          color: AppColors.gray01,
        ),

        // Star
        AppStarWidget(
          isRated: false,
          color: AppColors.gray01,
        ),
      ],
    );
  }
}
