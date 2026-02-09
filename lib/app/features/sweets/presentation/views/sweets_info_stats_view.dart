import 'package:flutter/material.dart';

class SweetsInfoStatsView extends StatelessWidget {
  const SweetsInfoStatsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Stat
        _getOneStatWidget(
          iconData: Icons.favorite_rounded,
          title: 'Likes',
          subtitle: '150',
        ),

        // Stat
        _getOneStatWidget(
          iconData: Icons.airplanemode_active_rounded,
          title: 'Time',
          subtitle: '15 min',
        ),

        // Stat
        _getOneStatWidget(
          iconData: Icons.call_rounded,
          title: 'Call',
          subtitle: '2150',
        ),
      ],
    );
  }

  Widget _getOneStatWidget({
    required IconData iconData,
    required String title,
    required String subtitle,
  }) {
    return Column(
      children: [
        // Icon
        Icon(
          iconData,
        ),

        // Title
        Text(
          title,
        ),

        // Subtitle
        Text(
          subtitle,
        ),
      ],
    );
  }
}
