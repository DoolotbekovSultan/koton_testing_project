import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';

class AppDropDown<T> extends StatelessWidget {
  final T? value;
  final String? hintText;
  final String? errorText;
  final bool? hasError;
  final List<T> items;
  final String Function(T) itemToString;
  final Function(T?) onChanged;

  const AppDropDown({
    super.key,
    required this.items,
    required this.itemToString,
    required this.onChanged,
    this.value,
    this.hintText,
    this.errorText,
    this.hasError,
  });

  bool get isError => hasError ?? (errorText != null);

  @override
  Widget build(BuildContext context) {
    final borderColor = isError ? AppColors.destructive : AppColors.border;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonHideUnderline(
          child: DropdownButton2<T>(
            valueListenable: ValueNotifier<T?>(value),
            isExpanded: true,

            hint: Text(
              hintText ?? '',
              overflow: TextOverflow.ellipsis,
              style: AppTextThemes.notoSans.bodySmall?.withColor(
                AppColors.mutedForeground,
              ),
            ),

            selectedItemBuilder: (context) {
              return items.map((item) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    itemToString(item),
                    overflow: TextOverflow.ellipsis,
                    style: AppTextThemes.notoSans.bodySmall?.withColor(
                      AppColors.foreground,
                    ),
                  ),
                );
              }).toList();
            },

            items: items.map((item) {
              return DropdownItem<T>(
                value: item,
                height: 40.h,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      itemToString(item),
                      overflow: TextOverflow.ellipsis,
                      style: AppTextThemes.notoSans.bodySmall?.withColor(
                        AppColors.foreground,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),

            onChanged: onChanged,

            buttonStyleData: ButtonStyleData(
              height: 40.h,
              width: double.infinity,
              padding: EdgeInsets.only(left: 12.w, right: 12.w),
              decoration: BoxDecoration(
                color: AppColors.background1,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: borderColor,
                  width: 1.w,
                ),
              ),
            ),

            menuItemStyleData: MenuItemStyleData(
              // height: 40.h,
              padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
              selectedMenuItemBuilder: (context, child) {
                return ColoredBox(
                  color: const Color(0xFFE2E8F0),
                  child: child,
                );
              },
            ),

            iconStyleData: IconStyleData(
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.mutedForeground,
                size: 22.r,
              ),
            ),

            dropdownStyleData: DropdownStyleData(
              maxHeight: 160.h,
              offset: Offset(0, -2.h),
              elevation: 2,
              padding: EdgeInsets.zero,
              decoration: BoxDecoration(
                color: AppColors.background1,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: AppColors.border,
                  width: 1.w,
                ),
              ),
            ),
          ),
        ),

        if (errorText != null) ...[
          SizedBox(height: 4.h),
          Text(
            errorText!,
            style: AppTextThemes.notoSans.bodySmall?.withColor(
              AppColors.destructive,
            ),
          ),
        ],
      ],
    );
  }
}