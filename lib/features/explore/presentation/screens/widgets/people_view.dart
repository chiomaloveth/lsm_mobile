import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/network_card.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';

class PeopleView extends ConsumerStatefulWidget {
  const PeopleView({
    super.key,
    this.isTherapist = false,
    this.isCounsellor = false,
    this.onTap,
  });

  final bool isTherapist;
  final bool isCounsellor;
  final VoidCallback? onTap;

  @override
  ConsumerState<PeopleView> createState() => _PeopleViewState();
}

class _PeopleViewState extends ConsumerState<PeopleView> {
  List<bool> _isFollowing = [];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(postProvider.notifier).getPopularUsers(context);
      _isFollowing = List.filled(
        ref.read(postProvider).popularUsers?.data.length ?? 0,
        false,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final popularUsers = ref.watch(postProvider).popularUsers;
    return Expanded(
      child: ListView.builder(
        itemCount: popularUsers?.data.length ?? 0,
        itemBuilder: (_, index) {
          final user = popularUsers?.data[index];
          return Column(
            children: [
              NetworkCard(
                isTherapist: widget.isTherapist,
                isCounsellor: widget.isCounsellor,
                name: "${user?.firstName} ${user?.lastName}",
                username: user?.username ?? '',
                isFollowing: _isFollowing[index],
                callback: () {
                  ref
                      .read(postProvider.notifier)
                      .followUser(context, user?.id ?? '', _isFollowing[index]);
                },
              ).onTap(onTap: widget.onTap).padOnly(bottom: 5),
              Container(
                width: double.infinity,
                height: 1,
                color: context.colorScheme.secondary.withOpacity(0.2),
              ),
            ],
          );
        },
      ),
    );
  }
}
