// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key});

  static const String routeName = '/report-screen';

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  List<ReportCardModel> reportOptions = [
    ReportCardModel(title: '🔞 Hate Speech or Harassment', isSelected: false),
    ReportCardModel(title: '🚫 Violence or Threats', isSelected: false),
    ReportCardModel(title: '❌ Self-Harm or Suicide Concern', isSelected: false),
    ReportCardModel(title: '🏴 False Information', isSelected: false),
    ReportCardModel(title: '💬 Spam or Scam', isSelected: false),
    ReportCardModel(
      title: '👀 Explicit or Inappropriate Content',
      isSelected: false,
    ),
  ];

  ReportCardModel? reportCardModel;

  @override
  /*************  ✨ Windsurf Command ⭐  *************/
  /// The main build method of the report screen widget.
  ///
  /// This screen shows a list of reasons why a user can report a post.
  /// The user can select one of the reasons and then click the
  /// "Continue" button to go to the next screen.
  /*******  513101ee-4d29-4b85-a390-8a11634480ed  *******/
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Report post'),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 1,
            color: context.colorScheme.secondary.withOpacity(0.2),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextHeader('Report this post', fontSize: 24),
                8.verticalSpace,
                TextRegular(
                  'Help us keep LSM Media a safe and supportive space. Why are you reporting this post?',
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                ),
                20.verticalSpace,
                TextRegular('Select a reason', fontSize: 18),
                ...reportOptions.map(
                  (e) => ReportCard(
                    title: e.title,
                    isSelected: e.isSelected,
                    onChanged: (value) {
                      setState(() {
                        for (var option in reportOptions) {
                          option.isSelected = false;
                        }
                        e.isSelected = value!;
                        if (e.isSelected) {
                          reportCardModel = e;
                        } else {
                          reportCardModel = null;
                        }
                      });
                    },
                  ),
                ),
                const Spacer(),
                CustomButton(
                  title: 'Continue',
                  onTap: () async {
                    if (reportCardModel == null) {
                      showCustomSnackBar(
                        context,
                        message: 'Please select a reason',
                      );
                      return;
                    }

                    // context.pop();
                  },
                  activeButton: reportCardModel != null,
                ),
                50.verticalSpace,
              ],
            ).padSymmetric(horizontal: 14.w, vertical: 14.h),
          ),
        ],
      ),
    );
  }
}

class ReportCard extends StatelessWidget {
  const ReportCard({
    super.key,
    required this.title,
    required this.isSelected,
    this.onChanged,
  });

  final String title;
  final bool isSelected;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            TextRegular(title, fontSize: 18),
            const Spacer(),
            Checkbox(
              value: isSelected,
              onChanged: onChanged,
              checkColor: context.colorScheme.surface,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              side: BorderSide(
                color: context.colorScheme.onSecondary.withOpacity(0.5),
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ],
        ).padSymmetric(horizontal: 12.w, vertical: 10.h),
        Container(
          width: double.infinity,
          height: 1,
          color: context.colorScheme.secondary.withOpacity(0.2),
        ),
      ],
    );
  }
}

class ReportCardModel {
  ReportCardModel({required this.title, this.isSelected = false});
  final String title;
  bool isSelected;
}
