import 'package:first_app/app/core/values/app_colors.dart';
import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:first_app/app/core/values/app_strings.dart';
import 'package:first_app/app/global_widgets/app_avatar_widget.dart';
import 'package:first_app/app/global_widgets/app_button_widget.dart';
import 'package:first_app/app/global_widgets/app_circle_button_widget.dart';
import 'package:first_app/app/global_widgets/app_icon_widget.dart';
import 'package:first_app/app/global_widgets/app_image_widget.dart';
import 'package:first_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:gap/gap.dart';

import '../../domain/entities/post.dart';

class PostWidget extends StatelessWidget {
  final Post post;

  const PostWidget({
    super.key,
    required this.post,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.zero,
        vertical: AppDimensions.paddingOrMargin04,
      ),
      elevation: AppDimensions.zero,
      shape: null,
      child: Container(
        padding: const EdgeInsetsDirectional.only(
          top: AppDimensions.paddingOrMargin06,
        ),
        color: AppColors.white01,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///region Header

            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.paddingOrMargin12,
              ),
              child: _PostHeaderWidget(
                post: post,
              ),
            ),

            ///endregion Header

            // Space
            const Gap(
              AppDimensions.paddingOrMargin04,
            ),

            ///region Caption

            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.paddingOrMargin12,
              ),
              child: AppTextWidget(
                text: post.caption,
              ),
            ),

            ///endregion Caption

            // Space
            if (post.imageUrl != null)
              const Gap(
                AppDimensions.paddingOrMargin10,
              ),

            ///region Image

            if (post.imageUrl != null)
              AppImageWidget(
                path: post.imageUrl!,
              ),

            ///endregion Image

            // Space
            const Gap(
              AppDimensions.paddingOrMargin10,
            ),

            ///region Stats

            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.paddingOrMargin12,
              ),
              child: _PostStatsWidget(
                post: post,
              ),
            ),

            ///endregion Stats

            // Space
            const Gap(
              AppDimensions.paddingOrMargin10,
            ),

            // Divider
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.paddingOrMargin12,
              ),
              child: Divider(
                thickness: AppDimensions.thickness01,
                height: AppDimensions.zero,
              ),
            ),

            // Space
            const Gap(
              AppDimensions.paddingOrMargin10,
            ),

            ///region Buttons

            const Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.paddingOrMargin12,
              ),
              child: _PostButtonsWidget(),
            ),

            ///endregion Buttons
          ],
        ),
      ),
    );
  }
}

class _PostHeaderWidget extends StatelessWidget {
  final Post post;

  const _PostHeaderWidget({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context,) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Avatar
        AppAvatarWidget(
          imageUrl: post.user.imageUrl ?? '',
        ),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin08,
        ),

        // Username & Time Ago
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Username
              AppTextWidget(
                text: post.user.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),

              // Time Ago
              Row(
                children: [
                  // Text
                  AppTextWidget(
                    text: '${post.timeAgo} • ',
                    style: const TextStyle(
                      color: AppColors.gray02,
                      fontSize: AppDimensions.fontSize12,
                    ),
                  ),

                  // Icon
                  const AppIconWidget(
                    iconData: Icons.public,
                    color: AppColors.gray02,
                    size: AppDimensions.iconSize12,
                  )
                ],
              ),
            ],
          ),
        ),

        // Menu Icon
        AppCircleButtonWidget(
          iconData: Icons.more_horiz,
          onPressed: () {},
        ),
      ],
    );
  }
}

class _PostStatsWidget extends StatelessWidget {
  final Post post;

  const _PostStatsWidget({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context,) {
    const statTextStyle = TextStyle(
      color: AppColors.gray02,
      fontSize: AppDimensions.fontSize12,
    );

    return Row(
      children: [
        // Like Icon
        Container(
          padding: const EdgeInsetsDirectional.all(
            AppDimensions.paddingOrMargin04,
          ),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: const AppIconWidget(
            iconData: Icons.thumb_up,
            size: AppDimensions.iconSize10,
            color: AppColors.white01,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin04,
        ),

        // Likes
        AppTextWidget(
          text: '${post.likes}',
          style: statTextStyle,
        ),

        // Spacer
        const Spacer(),

        // Comments
        AppTextWidget(
          text: '${post.comments} ${AppStrings.comments}',
          style: statTextStyle,
        ),

        // Space
        const Gap(
          AppDimensions.paddingOrMargin08,
        ),

        // Shares
        AppTextWidget(
          text: '${post.shares} ${AppStrings.shares}',
          style: statTextStyle,
        )
      ],
    );
  }
}

class _PostButtonsWidget extends StatelessWidget {
  const _PostButtonsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context,) {
    return Row(
      children: [
        // Like
        Expanded(
          child: AppButtonWidget(
            iconData: Icons.thumb_up,
            text: AppStrings.like,
            onPressed: () {},
          ),
        ),

        // Comment
        Expanded(
          child: AppButtonWidget(
            iconData: MdiIcons.commentOutline,
            text: AppStrings.comment,
            onPressed: () {},
          ),
        ),

        // share
        Expanded(
          child: AppButtonWidget(
            iconData: MdiIcons.shareOutline,
            text: AppStrings.share,
            onPressed: () {},
          ),
        )
      ],
    );
  }
}
