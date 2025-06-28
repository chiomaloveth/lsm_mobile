// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/enums.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:talker/talker.dart';

AppBar createPostAppBar(
  BuildContext context,
  GlobalKey menuKey,
  WidgetRef ref,
) {
  ValueNotifier<String> categoryValue = ValueNotifier('');
  final category = ref.watch(postProvider).categories;
  return AppBar(
    backgroundColor: Colors.transparent,
    forceMaterialTransparency: true,
    titleSpacing: 0,
    leading: Icon(
      CupertinoIcons.back,
      color: context.colorScheme.onSecondary,
    ).onTap(onTap: () => context.pop()),
    title: TextRegular('New Post', fontSize: 18),
    centerTitle: false,
    actions: [
      ValueListenableBuilder(
        valueListenable: categoryValue,
        builder: (context, value, _) {
          return InkWell(
            key: menuKey,
            onTap: () {
              final RenderBox renderBox =
                  menuKey.currentContext!.findRenderObject() as RenderBox;
              final Offset offset = renderBox.localToGlobal(Offset.zero);
              final Size size = renderBox.size;
              showMenu(
                context: context,
                position: RelativeRect.fromLTRB(
                  offset.dx,
                  offset.dy + size.height,
                  offset.dx + size.width,
                  0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                items:
                    category != null
                        ? category
                            .map(
                              (e) => _buildMenuItem(
                                context,
                                icon: null,
                                label: e.title,
                                color: context.colorScheme.onSecondary,
                                category: category.map((e) => e.title).toList(),
                                onTap: () {
                                  categoryValue.value = e.title;
                                  ref.read(postProvider).category = e;
                                },
                              ),
                            )
                            .toList()
                        : [],
              );
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: context.colorScheme.onSecondary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  TextRegular(
                    categoryValue.value.isEmpty
                        ? ref.watch(postProvider).state == LoadingState.loading
                            ? 'Loading...'
                            : 'Select Category'
                        : categoryValue.value[0].toUpperCase() +
                            categoryValue.value.substring(1),
                    color:
                        categoryValue.value.isNotEmpty
                            ? context.colorScheme.onSecondary
                            : context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  5.horizontalSpace,
                  Icon(
                    CupertinoIcons.chevron_down,
                    color:
                        categoryValue.value.isNotEmpty
                            ? context.colorScheme.onSecondary
                            : context.colorScheme.onSecondary.withOpacity(0.5),
                    size: 18.sp,
                  ),
                ],
              ),
            ),
          ).padOnly(right: 14);
        },
      ),
    ],
  );
}

PopupMenuItem _buildMenuItem(
  BuildContext context, {
  required IconData? icon,
  required String label,
  required Color? color,
  required VoidCallback onTap,
  required List<String> category,
}) {
  return PopupMenuItem(
    onTap: onTap,
    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
    child: Column(
      children: [
        Row(
          children: [
            if (icon != null) Icon(icon, color: color, size: 20),
            12.horizontalSpace,
            TextRegular(
              label[0].toUpperCase() + label.substring(1),
              style: TextStyle(color: color),
            ),
          ],
        ).padSymmetric(horizontal: 16),
        8.verticalSpace,
        if (category.length - 1 != category.indexOf(label))
          Divider(
            color: context.colorScheme.onSecondary.withOpacity(0.05),
            thickness: 1,
          ),
      ],
    ),
  );
}
