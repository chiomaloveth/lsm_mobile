import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/network_card.dart';
import 'package:lsm_app/features/explore/model/explore_users.dart';
import 'package:lsm_app/features/explore/presentation/provider/explore_provider.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/features/profile/presentation/screens/others_profile_screen.dart';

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

  // @override
  // void initState() {
  //   log("widget.isTherapist: ${widget.isTherapist}");
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //   });
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    List<ExploreUser> exploreUsers = [];
    setState(() {
      exploreUsers = ref.watch(exploreProvider).exploreUsers;
      _isFollowing =
          ref
              .read(exploreProvider)
              .exploreUsers
              .map((e) => e.isFollowing)
              .toList();
    });
    return Expanded(
      child: ListView.builder(
        itemCount: exploreUsers.length,
        itemBuilder: (_, index) {
          final user = exploreUsers[index];
          return Column(
            children: [
              NetworkCard(
                    isTherapist: widget.isTherapist,
                    isCounsellor: widget.isCounsellor,
                    name: "${user.firstName} ${user.lastName}",
                    username: user.username,
                    isFollowing: _isFollowing[index],
                    user: UserData(
                      id: user.id,
                      firstName: user.firstName,
                      lastName: user.lastName,
                      username: user.username,
                      profilePicture: user.profilePicture,
                    ),
                    callback: () {
                      ref
                          .read(postProvider.notifier)
                          .followUser(context, user.id, _isFollowing[index]);
                    },
                  )
                  .onTap(
                    onTap: () {
                      if (widget.onTap != null) {
                        widget.onTap!();
                      } else {
                        context.push(
                          OthersProfileScreen.routeName,
                          extra: user.id,
                        );
                      }
                    },
                  )
                  .padOnly(bottom: 5),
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
