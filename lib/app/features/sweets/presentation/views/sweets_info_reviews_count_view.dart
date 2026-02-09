import 'package:first_app/app/core/values/app_strings.dart';
import 'package:flutter/material.dart';

class SweetsInfoReviewsCountView extends StatelessWidget {
  const SweetsInfoReviewsCountView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Text(
      '150 ${AppStrings.reviews}',
    );
  }
}
