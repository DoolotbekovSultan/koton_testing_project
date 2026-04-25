import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/text_styles/app_text_themes.dart';
import '../../../../../core/theme/text_styles/text_style_color_extension.dart';

class AppDateField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final VoidCallback onTap;
  final String? errorText;
  final bool? hasError;

  const AppDateField({
    super.key,
    required this.controller,
    required this.onTap,
    this.hintText,
    this.errorText,
    this.hasError,
  });

  bool get isError => hasError ?? (errorText != null);

  @override
  Widget build(BuildContext context) {
    final borderColor = isError ? AppColors.destructive : AppColors.border;
    final outlineInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(
        color: borderColor,
        width: 1,
      ),
    );

    return Column(
      children: [
        SizedBox(
          height: 40.h,
          child: TextField(
            controller: controller,
            readOnly: true,
            onTap: onTap,
            style: AppTextThemes.notoSans.bodySmall?.copyWith(
              color: AppColors.foreground,
            ),
            decoration: InputDecoration(
              hintText: hintText ?? 'Date of birth',
              hintStyle: AppTextThemes.notoSans.bodySmall
                  ?.withColor(AppColors.mutedForeground),
              filled: true,
              fillColor: AppColors.background1,
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
              enabledBorder: outlineInputBorder,
              focusedBorder: outlineInputBorder,
              suffixIcon: Icon(
                Icons.calendar_today_outlined,
                color: AppColors.mutedForeground,
                size: 16.w,
              ),
            ),
          ),
        ),
        if (errorText != null)
          SizedBox(width: double.infinity, child: Text(errorText!, style: AppTextThemes.notoSans.bodySmall?.withColor(AppColors.destructive), textAlign: TextAlign.start,))
      ],
    );
  }
}