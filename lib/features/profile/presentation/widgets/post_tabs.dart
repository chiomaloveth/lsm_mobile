// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';

class PostsTab extends StatelessWidget {
  const PostsTab({super.key, this.showPadding = false});
  final bool showPadding;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.only(top: 0),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Column(
            children: [
              ThreadCard(
                username: '@username',
                name: 'John Doe',
                content:
                    'There are days when getting out of bed feels like an uphill battle. It\'s as if I\'m submerged in my own thoughts, much like @johnboyega. Is anyone else experiencing this? ',
              ),
              Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
            ],
          ).padSymmetric(horizontal: showPadding ? 14 : 0);
        },
      ),
    );
  }
}
