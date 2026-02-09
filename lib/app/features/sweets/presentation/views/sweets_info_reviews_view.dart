import 'package:flutter/material.dart';

import 'sweets_info_reviews_count_view.dart';
import 'sweets_info_reviews_stars_view.dart';

class SweetsInfoReviewsView extends StatelessWidget {
  const SweetsInfoReviewsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Stars
        SweetsInfoReviewsStarsView(),

        // Count
        SweetsInfoReviewsCountView(),
      ],
    );
  }
}
