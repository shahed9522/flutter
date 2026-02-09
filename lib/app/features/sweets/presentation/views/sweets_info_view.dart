import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'sweets_info_description_view.dart';
import 'sweets_info_reviews_view.dart';
import 'sweets_info_stats_view.dart';
import 'sweets_info_title_view.dart';

class SweetsInfoView extends StatelessWidget {
  const SweetsInfoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        SweetsInfoTitleView(),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin10,
        ),

        // Description
        SweetsInfoDescriptionView(),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin20,
        ),

        // Reviews
        SweetsInfoReviewsView(),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin20,
        ),

        // Stats
        SweetsInfoStatsView(),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin20,
        ),
      ],
    );
  }
}
