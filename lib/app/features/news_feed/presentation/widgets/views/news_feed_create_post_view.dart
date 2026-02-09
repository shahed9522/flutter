import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:first_app/app/core/values/app_strings.dart';
import 'package:first_app/app/global_widgets/app_avatar_widget.dart';
import 'package:first_app/app/global_widgets/app_button_widget.dart';
import 'package:first_app/app/global_widgets/app_text_widget.dart';
import 'package:first_app/extra/fake_date.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class NewsFeedCreatePostView extends StatelessWidget {
  const NewsFeedCreatePostView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsetsDirectional.only(
          start: AppDimensions.paddingOrMargin12,
          top: AppDimensions.paddingOrMargin08,
          end: AppDimensions.paddingOrMargin12,
          bottom: AppDimensions.zero,
        ),
        color: AppColors.white01,
        child: Column(
          children: [
            // What's in your mind
            Row(
              children: [
                // Avatar
                AppAvatarWidget(
                  imageUrl: FakeData.currentUser.imageUrl ?? '',
                ),

                // Space
                const Gap(
                  AppDimensions.paddingOrMargin08,
                ),

                // Text
                Expanded(
                  child: AppTextWidget(
                    text: AppStrings.whatsInYourMind,
                  ),
                )
              ],
            ),

            // Divider
            const Divider(
              height: AppDimensions.height10,
              thickness: AppDimensions.thickness_5,
            ),

            // Buttons
            SizedBox(
              height: AppDimensions.height40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Live
                  AppButtonWidget(
                    onPressed: () {},
                    iconData: Icons.videocam,
                    iconColor: AppColors.red01,
                    text: AppStrings.live,
                    textStyle: const TextStyle(
                      color: AppColors.red01,
                    ),
                  ),

                  // Divider
                  const VerticalDivider(
                    width: AppDimensions.thickness08,
                  ),

                  // Photo
                  AppButtonWidget(
                    onPressed: () {},
                    iconData: Icons.photo_library,
                    iconColor: AppColors.green01,
                    text: AppStrings.photo,
                    textStyle: const TextStyle(
                      color: AppColors.green01,
                    ),
                  ),

                  // Divider
                  const VerticalDivider(
                    width: AppDimensions.thickness08,
                  ),

                  // Room
                  AppButtonWidget(
                    onPressed: () {},
                    iconData: Icons.video_call,
                    iconColor: AppColors.purple01,
                    text: AppStrings.room,
                    textStyle: const TextStyle(
                      color: AppColors.purple01,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
