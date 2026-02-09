import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:first_app/app/core/values/app_strings.dart';
import 'package:first_app/app/global_widgets/app_circle_button_widget.dart';
import 'package:first_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class NewsFeedAppBarView extends StatelessWidget {
  const NewsFeedAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SliverAppBar(
      backgroundColor: AppColors.white01,
      title: const AppTextWidget(
        text: AppStrings.appName,
        style: TextStyle(
          color: AppColors.primary,
          fontSize: AppDimensions.fontSize28,
          fontWeight: FontWeight.bold,
          letterSpacing: -1.2,
        ),
      ),
      centerTitle: false,
      floating: false,
      pinned: true,
      actions: [
        // Search
        AppCircleButtonWidget(
          iconData: Icons.search,
          onPressed: () {},
        ),

        // Messenger
        AppCircleButtonWidget(
          iconData: MdiIcons.facebookMessenger,
          onPressed: () {},
        ),
      ],
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    );
  }
}
