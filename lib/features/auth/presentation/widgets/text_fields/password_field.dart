import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';

class PasswordField extends StatefulWidget {
  final String? errorText;
  final bool? hasError;
  final TextEditingController controller;

  const PasswordField({
    super.key,
    required this.controller,
    this.errorText,
    this.hasError,
  });

  bool get isError => hasError ?? (errorText != null);

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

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
            obscuringCharacter: '*',
            style: AppTextThemes.notoSans.bodySmall,
            decoration: InputDecoration(
              hintText: 'Password',
              hintStyle: AppTextThemes.notoSans.bodySmall?.withColor(AppColors.mutedForeground),
              filled: true,
              fillColor: AppColors.background1,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
              ),
              enabledBorder: outlineInputBorder,
              focusedBorder: outlineInputBorder,
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                  icon: Icon(
                    _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: const Color(0xFF64748B),
                  )
                ),
              ),
            ),
          ),
        ),
        if (widget.errorText != null)
          SizedBox(width: double.infinity, child: Text(widget.errorText!, style: AppTextThemes.notoSans.bodySmall?.withColor(AppColors.destructive), textAlign: TextAlign.start,))
      ],
    );
  }
}