import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'sweets_image_view.dart';
import 'sweets_info_view.dart';

class SweetsContentView extends StatelessWidget {
  const SweetsContentView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView(
      padding: EdgeInsets.zero,
      scrollDirection: Axis.vertical,
      children: [
        // Image
        SweetsImageView(),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin16,
        ),

        // Info
        SweetsInfoView(),
      ],
    );
  }
}
