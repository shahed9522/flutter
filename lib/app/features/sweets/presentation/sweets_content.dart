import 'package:flutter/material.dart';

import 'views/sweets_content_view.dart';
import 'views/sweets_header_view.dart';

class SweetsContent extends StatelessWidget {
  const SweetsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Header
        SweetsHeaderView(),

        // Content
        Expanded(
          child: SweetsContentView(),
        ),
      ],
    );
  }
}
