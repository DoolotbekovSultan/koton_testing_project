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
import 'package:koton/features/auth/presentation/widgets/custom_calendar.dart';
import 'package:koton/features/auth/presentation/widgets/text_fields/password_field.dart';
import 'package:koton/features/auth/presentation/widgets/text_fields/phone_input.dart';
import '../../../../core/theme/buttons/app_butoon_variant.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool get isNotEmptyFields => _phoneController.text.isNotEmpty && _passwordController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading = state.maybeMap(loading: (_) => true, orElse: () => false);
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 24.h),
          child: Column(
            children: [
              PhoneInput(
                controller: _phoneController,
                errorText: state.maybeMap(
                  error: (value) => value.phoneError,
                  orElse: () => null,
                ),
              ),
              Gap.h24,
              PasswordField(
                controller: _passwordController,
                errorText: state.maybeMap(
                  error: (value) => value.passwordError,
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
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  label: "Log in",
                  variant: AppButtonVariant.primary,
                  isLoading: isLoading,
                  size: AppButtonSize.lg,
                  onPressed: isLoading || isNotEmptyFields ? null : () {
                    debugPrint(
                      "${_phoneController.text} ${_passwordController.text}",
                    );
                    context.read<AuthBloc>().add(
                      AuthEvent.login(
                        phone: _phoneController.text,
                        password: _passwordController.text,
                      ),
                    );
                  },
                ),
              ),
              Gap.h(300),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'By using our application, you consent',
                      style: AppTextThemes.notoSans.bodySmall?.withColor(
                        AppColors.foreground,
                      ),
                    ),
                    TextSpan(
                      text: 'to the processing of your data.',
                      style: AppTextThemes.notoSans.bodySmall?.withColor(
                        AppColors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
