import 'package:flutter/material.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class SettingTopBar extends StatelessWidget {
  SettingTopBar({super.key, required this.onTap});

  final Function(int) onTap;

  final ValueNotifier<int> _selectedTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _selectedTab,
      builder: (context, value, child) {
        return Row(
          children: [
            _buildSettingButton(
              context,
              label: 'Settings',
              isActive: _selectedTab.value == 0,
              onTap: () {
                _selectedTab.value = 0;
                onTap(0);
              },
            ),
            //Post
            _buildSettingButton(
              context,
              label: 'Posts',
              isActive: _selectedTab.value == 1,
              onTap: () {
                _selectedTab.value = 1;
                onTap(1);
              },
            ),
            //Saved
            _buildSettingButton(
              context,
              label: 'Saved',
              isActive: _selectedTab.value == 2,
              onTap: () {
                _selectedTab.value = 2;
                onTap(2);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingButton(
    BuildContext context, {
    required String label,
    required VoidCallback onTap,
    required isActive,
  }) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color:
                  isActive ? context.colorScheme.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Center(
          child: TextRegular(
            label,
            style: context.textTheme.bodyLarge?.copyWith(
              color:
                  isActive
                      ? context.colorScheme.onSecondary
                      : context.colorScheme.onSecondary.withOpacity(0.5),
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ).padSymmetric(vertical: 8),
        ),
      ).onTap(onTap: onTap),
    );
  }
}
