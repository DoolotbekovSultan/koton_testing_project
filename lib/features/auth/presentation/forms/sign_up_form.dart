import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/buttons/app_button.dart';
import 'package:koton/core/theme/gap.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';
import 'package:koton/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:koton/features/auth/presentation/bloc/auth_event.dart';
import 'package:koton/features/auth/presentation/bloc/auth_state.dart';
import 'package:koton/features/auth/presentation/widgets/checkbox_with_text.dart';
import 'package:koton/features/auth/presentation/widgets/text_fields/app_text_field.dart';
import 'package:koton/features/auth/presentation/widgets/text_fields/password_field.dart';
import 'package:koton/features/auth/presentation/widgets/text_fields/phone_input.dart';
import '../../../../core/di/di.dart';
import '../../../../core/theme/buttons/app_butoon_variant.dart';
import '../widgets/custom_calendar.dart';
import '../widgets/text_fields/app_date_field.dart';
import '../widgets/text_fields/app_drop_down.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  late final AuthBloc _bloc;
  late final TextEditingController _nameController;
  late final TextEditingController _surnameController;
  String? selectedGender;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dateOfBirthController;

  final LayerLink _dateFieldLink = LayerLink();

  bool _showCalendar = false;
  DateTime? _birthDate;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<AuthBloc>();

    _nameController = TextEditingController();
    _surnameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _dateOfBirthController = TextEditingController();

    _nameController.addListener(_onChanged);
    _surnameController.addListener(_onChanged);
    _emailController.addListener(_onChanged);
    _phoneController.addListener(_onChanged);
  }

  void _onChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dateOfBirthController.dispose();
    super.dispose();
  }

  void _toggleCalendar() {
    setState(() {
      _showCalendar = !_showCalendar;
    });
  }

  void _selectDate(DateTime date) {
    setState(() {
      _birthDate = date;
      _dateOfBirthController.text = "${date.day}.${date.month}.${date.year}";
      _showCalendar = false;
    });
  }

  bool get isNotEmptyFields =>
      _nameController.text.trim().isNotEmpty &&
          _surnameController.text.trim().isNotEmpty &&
          selectedGender != null &&
          _emailController.text.trim().isNotEmpty &&
          _birthDate != null &&
          _phoneController.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      bloc: _bloc,
      builder: (context, state) {
        final isLoading = state.maybeMap(
          loading: (_) => true,
          orElse: () => false,
        );
        return Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: Column(
                children: [
                  AppTextField(
                    controller: _nameController,
                    hintText: "Name",
                    errorText: state.maybeMap(
                      error: (value) => value.nameError,
                      orElse: () => null,
                    ),
                  ),
                  Gap.h24,
                  AppTextField(
                    controller: _surnameController,
                    hintText: "Surname",
                    errorText: state.maybeMap(
                      error: (value) => value.surnameError,
                      orElse: () => null,
                    ),
                  ),
                  Gap.h24,
                  AppDropDown<String>(
                    value: selectedGender,
                    hintText: 'Gender',
                    items: ['Male', 'Female'],
                    itemToString: (item) => item,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value;
                      });
                    },
                    errorText: state.maybeMap(
                      error: (value) => value.genderError,
                      orElse: () => null,
                    ),
                  ),
                  Gap.h24,
                  AppTextField(
                    controller: _emailController,
                    hintText: "Email",
                    errorText: state.maybeMap(
                      error: (value) => value.emailError,
                      orElse: () => null,
                    ),
                  ),
                  Gap.h24,
                  CompositedTransformTarget(
                    link: _dateFieldLink,
                    child: AppDateField(
                      controller: _dateOfBirthController,
                      onTap: _toggleCalendar,
                      errorText: state.maybeMap(
                        error: (value) => value.dateOfBirthError,
                        orElse: () => null,
                      ),
                    ),
                  ),
                  Gap.h(2),
                  CheckboxWithText(
                    textSpans: [
                      TextSpan(
                        text: "I don't want to indicate my date of birth",
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                  Gap.h24,
                  PhoneInput(
                    controller: _phoneController,
                    errorText: state.maybeMap(
                      error: (value) => value.phoneError,
                      orElse: () => null,
                    ),
                  ),
                  Gap.h24,
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'I forgot my password',
                      style: AppTextThemes.notoSans.bodySmall?.withColor(
                        AppColors.blue,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                  Gap.h24,
                  CheckboxWithText(
                    textSpans: [
                      TextSpan(
                        text: 'I agree with ',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.mutedForeground,
                        ),
                      ),
                      TextSpan(
                        text: 'Koton Club Rules',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.blue,
                        ),
                      ),
                    ],
                  ),
                  Gap.h12,
                  CheckboxWithText(
                    textSpans: [
                      TextSpan(
                        text: 'I give my consent ',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.mutedForeground,
                        ),
                      ),
                      TextSpan(
                        text: 'to the processing of personal data',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.blue,
                        ),
                      ),
                      TextSpan(
                        text:
                            ' and receiving news, advertising mailings, SMS and calls.',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                  Gap.h12,
                  CheckboxWithText(
                    textSpans: [
                      TextSpan(
                        text: 'have read and fully agree with ',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.mutedForeground,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Full rules of participation in the Koton Club loyalty program.',
                        style: AppTextThemes.notoSans.bodySmall?.withColor(
                          AppColors.blue,
                        ),
                      ),
                    ],
                  ),
                  Gap.h24,
                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      label: "Sign up",
                      variant: AppButtonVariant.primary,
                      isLoading: isLoading,
                      size: AppButtonSize.lg,
                      onPressed: isLoading || !isNotEmptyFields
                          ? null
                          : () {
                        _bloc.add(
                          AuthEvent.register(
                            name: _nameController.text,
                            surname: _surnameController.text,
                            gender: selectedGender,
                            email: _emailController.text,
                            dateOfBirth: _birthDate,
                            phone: _phoneController.text,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            if (_showCalendar)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    setState(() {
                      _showCalendar = false;
                    });
                  },
                  child: Stack(
                    children: [
                      CompositedTransformFollower(
                        link: _dateFieldLink,
                        showWhenUnlinked: false,
                        offset: Offset(110.w, 44.h),
                        child: GestureDetector(
                          onTap: () {},
                          child: Material(
                            color: Colors.transparent,
                            child: CustomCalendar(
                              selectedDate: _birthDate,
                              onDateSelected: _selectDate,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
