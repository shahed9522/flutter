import 'package:first_app/app/core/values/app_assets.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

class SweetsImageView extends StatelessWidget {
  const SweetsImageView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Image.asset(
      AppAssets.imgSweets,
      height: AppDimensions.height300,
      fit: BoxFit.fitWidth,
    );
  }
}
