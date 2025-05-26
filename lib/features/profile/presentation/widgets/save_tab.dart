// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';

class SavedTab extends StatelessWidget {
  const SavedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Column(
            children: [
              ThreadCard(
                username: '@username',
                name: 'John Doe',
                content: 'Hello world',
                isSaved: true,
              ),
              Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
            ],
          );
        },
      ),
    );
  }
}
