import 'package:flutter/material.dart';

import 'sweets_content.dart';

class SweetsPage extends StatelessWidget {
  const SweetsPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: SweetsContent(),
    );
  }
}
