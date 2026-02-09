import 'package:first_app/app/features/posts/presentation/widgets/post_widget.dart';
import 'package:first_app/extra/fake_date.dart';
import 'package:flutter/material.dart';

class NewsFeedPostsView extends StatelessWidget {
  const NewsFeedPostsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        childCount: FakeData.posts.length,
        (
          BuildContext context,
          int index,
        ) {
          final post = FakeData.posts[index];

          return PostWidget(
            post: post,
          );
        },
      ),
    );
  }
}
