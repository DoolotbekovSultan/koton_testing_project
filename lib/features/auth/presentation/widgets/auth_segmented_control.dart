import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_radius.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';

import '../../../../core/theme/app_colors.dart';

class AuthSegmentedControl extends StatelessWidget {
  final bool isLoginSelected;
  final ValueChanged<bool> onChanged;

  const AuthSegmentedControl({
    super.key,
    required this.isLoginSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
      height: 40.h,
      decoration: BoxDecoration(
        color: AppColors.muted,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentItem(
              title: 'Log in',
              isSelected: isLoginSelected,
              onTap: () => onChanged(true),
            ),
          ),
          Expanded(
            child: _SegmentItem(
              title: 'Sing up',
              isSelected: !isLoginSelected,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentItem({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        // padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.background1 : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: isSelected
              ? Border.all(
            color: AppColors.border,
            width: 1.w,
          ) : null,
          boxShadow: isSelected ? [
            BoxShadow(
              offset: Offset(0, 1),
              blurRadius: 3,
              spreadRadius: 0,
              color: Colors.black.withValues(alpha: 0.1),
            ),
          ] : null,
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: AppTextThemes.notoSans.bodyLarge?.withColor(AppColors.foreground)
        ),
      ),
    );
  }
}