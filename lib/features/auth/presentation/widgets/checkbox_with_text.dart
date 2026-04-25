import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gap.dart';

class CheckboxWithText extends StatefulWidget {
  final List<TextSpan> textSpans;

  const CheckboxWithText({
    super.key,
    required this.textSpans,
  });

  @override
  State<CheckboxWithText> createState() => _CheckboxWithTextState();
}

class _CheckboxWithTextState extends State<CheckboxWithText> {
  bool? checkboxValue = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 16.h,
          width: 16.w,
          child: Checkbox(
            value: checkboxValue,
            fillColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.selected)) {
                return Colors.blue;
              }
              return Colors.transparent;
            }),
            side: BorderSide(
              color: AppColors.border,
              width: 1,
            ),
            checkColor: AppColors.background1,
            onChanged: (value) {
              setState(() {
                checkboxValue = value;
              });
            },
          ),
        ),
        Gap.w8,
        Expanded(child: RichText(text: TextSpan(children: widget.textSpans))),
      ],
    );
  }
}
