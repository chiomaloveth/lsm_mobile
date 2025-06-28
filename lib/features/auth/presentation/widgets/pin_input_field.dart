import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class PinInputField extends StatefulWidget {
  const PinInputField({super.key, required this.controller, this.validator});

  final TextEditingController controller;
  final String? Function(String?)? validator;
  @override
  State<PinInputField> createState() => _PinInputFieldState();
}

class _PinInputFieldState extends State<PinInputField> {
  final int pinLength = 5;
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(pinLength, (_) => FocusNode());
    _controllers = List.generate(pinLength, (_) => TextEditingController());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onTextChanged(int index, String value) {
    if (value.length > 1) {
      // Handle paste
      final characters = value.characters.take(pinLength).toList();
      for (int i = 0; i < characters.length; i++) {
        _controllers[i].text = characters[i];
      }
      _updateMainController();
      _focusNodes[characters.length - 1].requestFocus();
    } else if (value.isNotEmpty) {
      if (index < pinLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _unfocusAll(); // 👈 Unfocus when last digit is entered
      }
      _updateMainController();
    } else {
      // backspace
      if (index > 0 && _controllers[index].text.isEmpty) {
        _focusNodes[index - 1].requestFocus();
      }
      _updateMainController();
    }
  }

  void _unfocusAll() {
    FocusScope.of(context).unfocus();
  }

  void _updateMainController() {
    widget.controller.text = _controllers.map((c) => c.text).join();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextRegular('Confirmation code', fontWeight: FontWeight.w500),
        4.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(pinLength, (index) {
            final isDashIndex = index == 2;
            return Row(
              children: [
                if (isDashIndex) ...[
                  _PinBox(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    onChanged: (val) => _onTextChanged(index, val),
                  ),
                  SizedBox(width: 12.w),
                  TextRegular(
                    '-',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
                  ),
                  // SizedBox(width: 12.w),
                ] else
                  _PinBox(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    onChanged: (val) => _onTextChanged(index, val),
                  ),
                SizedBox(width: 12.w),
              ],
            );
          }),
        ),
      ],
    );
  }
}

class _PinBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _PinBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45.w,
      height: 50.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colorScheme.onSecondary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: context.textTheme.bodyLarge?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: context.colorScheme.onSecondary,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
