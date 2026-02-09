import 'package:first_app/app/global_widgets/app_tab_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

import '../../news_feed/presentation/news_feed_page.dart';
import '../../notifications/presentation/notifications_page.dart';
import '../../videos/presentation/videos_page.dart';

class NavPage extends StatefulWidget {
  final String subPage;
  final String? username;

  var selectedIndex = 0;

  final items = [
    // News Feed
    const AppTabBarItem(
      iconData: MdiIcons.home,
      text: 'Home',
    ),

    // Videos
    const AppTabBarItem(
      iconData: Icons.video_call,
      text: 'Videos',
    ),

    // Notifications
    const AppTabBarItem(
      iconData: Icons.notifications,
      text: 'Notifications',
    ),
  ];

  final pages = [
    const NewsFeedPage(), // newsFeed
    const VideosPage(), // videos
    const NotificationsPage(), // notifications
  ];

  NavPage({
    super.key,
    required this.subPage,
    required this.username,
  });

  @override
  State<NavPage> createState() => _NavPageState();
}

class _NavPageState extends State<NavPage> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: widget.pages[widget.selectedIndex],
      bottomNavigationBar: AppTabBarWidget(
        items: widget.items,
        selectedIndex: widget.selectedIndex,
        onTap: (
          int index,
        ) {
          setState(
            () {
              widget.selectedIndex = index;
            },
          );
        },
        isBottomIndicator: false,
      ),
    );
  }
}
