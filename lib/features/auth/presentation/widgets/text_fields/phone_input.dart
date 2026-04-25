import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/gap.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';

class CountryModel {
  final String name;
  final String dialCode;
  final String flagPath;

  const CountryModel({
    required this.name,
    required this.dialCode,
    required this.flagPath,
  });
}

const List<CountryModel> countries = [
  CountryModel(name: 'Russia', dialCode: '+7', flagPath: 'assets/images/countries/russia.png'),
  CountryModel(name: 'Kyrgyzstan', dialCode: '+996', flagPath: 'assets/images/countries/kyrgyzstan.png'),
  CountryModel(name: 'United States', dialCode: '+1', flagPath: 'assets/images/countries/usa.png'),
];

class PhoneInput extends StatefulWidget {
  final TextEditingController controller;
  final String? errorText;
  final bool? hasError;

  const PhoneInput({
    super.key,
    required this.controller,
    this.errorText,
    this.hasError,
  });

  bool get isError => hasError ?? (errorText != null);

  @override
  State<PhoneInput> createState() => _PhoneInputState();
}

class _PhoneInputState extends State<PhoneInput> {
  final FocusNode _focusNode = FocusNode();

  CountryModel _selectedCountry = countries.first;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChanged);
  }

  void _handleFocusChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChanged)
      ..dispose();
    super.dispose();
  }

  Future<void> _pickCountry() async {
    final result = await showModalBottomSheet<CountryModel>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: ListView.separated(
            itemCount: countries.length,
            separatorBuilder: (_, _) => Divider(height: 1.h),
            itemBuilder: (context, index) {
              final country = countries[index];
              final isSelected = country.name == _selectedCountry.name;

              return ListTile(
                leading: Image.asset(country.flagPath, width: 32.w, height: 24.h,),
                title: Text(country.name),
                subtitle: Text(country.dialCode),
                trailing: isSelected ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, country),
              );
            },
          ),
        );
      },
    );

    if (result != null) {
      setState(() {
        _selectedCountry = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.isError
        ? AppColors.destructive
        : AppColors.border;

    return Column(
      children: [
        Container(
          height: 40.h,
          decoration: BoxDecoration(
            color: AppColors.background1,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            children: [
              InkWell(
                onTap: _pickCountry,
                borderRadius: BorderRadius.horizontal(left: Radius.circular(10.r)),
                child: SizedBox(
                  height: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Row(
                      children: [
                        Image.asset(_selectedCountry.flagPath, width: 32.w, height: 24.h,),
                        Gap.w(10),
                        const Icon(
                          Icons.unfold_more_rounded,
                          color: AppColors.mutedForeground,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(width: 1.w, height: double.infinity, color: borderColor),
              Gap.w12,
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  style: AppTextThemes.notoSans.bodySmall,
                  cursorColor: const Color(0xFF2563EB),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: 'Phone number',
                    hintStyle: AppTextThemes.notoSans.bodySmall?.withColor(
                      AppColors.mutedForeground,
                    ),
                  ),
                ),
              ),
              Gap.w12,
            ],
          ),
        ),
        if (widget.errorText != null)
          SizedBox(width: double.infinity, child: Text(widget.errorText!, style: AppTextThemes.notoSans.bodySmall?.withColor(AppColors.destructive), textAlign: TextAlign.start,))
      ],
    );
  }
}
