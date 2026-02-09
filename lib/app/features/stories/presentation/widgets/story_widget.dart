import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:first_app/app/core/values/app_strings.dart';
import 'package:first_app/app/features/users/domain/entities/user.dart';
import 'package:first_app/app/global_widgets/app_avatar_widget.dart';
import 'package:first_app/app/global_widgets/app_circle_button_widget.dart';
import 'package:first_app/app/global_widgets/app_image_widget.dart';
import 'package:first_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/story.dart';

class StoryWidget extends StatelessWidget {
  final Story? story; // For real story
  final User? currentUser; // For creating story
  final bool isAddStory;

  const StoryWidget({
    super.key,
    this.story,
    this.currentUser,
    this.isAddStory = false,
  }) : assert(
          isAddStory && currentUser != null || !isAddStory && story != null,
        );

  @override
  Widget build(BuildContext context,) {
    return Stack(
      children: [
        // Clipped image
        ClipRRect(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius12,
          ),
          child: AppImageWidget(
            path: isAddStory ? currentUser?.imageUrl ?? '' : story?.imageUrl ?? '',
            width: AppDimensions.width110,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        // Overlay
        Container(
          width: AppDimensions.width110,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: AppColors.linearGradient02,
            borderRadius: BorderRadius.circular(
              AppDimensions.radius12,
            ),
          ),
        ),

        // Add Story Button or User
        PositionedDirectional(
          start: AppDimensions.paddingOrMargin08,
          top: AppDimensions.paddingOrMargin08,
          child: isAddStory
              ? AppCircleButtonWidget(
                  iconData: Icons.add,
                  onPressed: () {},
                  iconColor: AppColors.primary,
                  iconSize: AppDimensions.iconSize24,
                  backgroundColor: AppColors.white01,
                  backgroundSize: AppDimensions.iconSize40,
                )
              : AppAvatarWidget(
                  imageUrl: story?.user.imageUrl ?? '',
                  isBordered: story?.isViewed == false,
                ),
        ),

        // Text
        PositionedDirectional(
          start: AppDimensions.paddingOrMargin08,
          end: AppDimensions.paddingOrMargin08,
          bottom: AppDimensions.paddingOrMargin08,
          child: AppTextWidget(
            text: isAddStory ? AppStrings.addToStory : story?.user?.name ?? '',
            style: const TextStyle(
              color: AppColors.white01,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
