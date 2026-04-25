import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? errorText;
  final bool? hasError;

  const AppTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.errorText,
    this.hasError,
  });

  bool get isError => hasError ?? (errorText != null);

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final bool _obscure = false;

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.isError ? AppColors.destructive : AppColors.border;
    final outlineInputBorder = OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide(
          color: borderColor,
          width: 1,
        )
    );

    return Column(
      children: [
        SizedBox(
          height: 40.h,
          child: TextField(
            controller: widget.controller,
            obscureText: _obscure,
            style: AppTextThemes.notoSans.bodySmall,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: AppTextThemes.notoSans.bodySmall?.withColor(AppColors.mutedForeground),
              filled: true,
              fillColor: AppColors.background1,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
              ),
              enabledBorder: outlineInputBorder,
              focusedBorder: outlineInputBorder,
            ),
          ),
        ),
        if (widget.errorText != null)
          SizedBox(width: double.infinity, child: Text(widget.errorText!, style: AppTextThemes.notoSans.bodySmall?.withColor(AppColors.destructive), textAlign: TextAlign.start,))
      ],
    );
  }
}