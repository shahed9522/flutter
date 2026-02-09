import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import 'app_icon_widget.dart';

class AppImageWidget extends StatelessWidget {
  final String path; // File, Assets and Url
  final double? width;
  final double? height;
  final BoxFit fit;

  const AppImageWidget({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final pathToCompare = path.toLowerCase();

    final isAssets = pathToCompare.startsWith(
      'assets',
    );

    if (isAssets) {
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
      );
    }

    final isNetwork = pathToCompare.startsWith(
      'http',
    );

    if (isNetwork) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
      );

      return CachedNetworkImage(
        imageUrl: path,
        width: width,
        height: height,
        fit: fit,
        placeholder: (
          BuildContext context,
          String url,
        ) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        },
        errorWidget: (
          BuildContext context,
          String url,
          Object error,
        ) {
          return const Center(
            child: AppIconWidget(
              iconData: Icons.error,
              color: AppColors.red01,
            ),
          );
        },
      );
    }

    return Image.file(
      File(
        path,
      ),
      width: width,
      height: height,
      fit: fit,
    );
  }
}
