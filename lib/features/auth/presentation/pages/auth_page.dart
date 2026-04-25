import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/constants/assets_paths/images_assets.dart';
import 'package:koton/core/di/di.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/gap.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/core/theme/text_styles/text_style_color_extension.dart';
import 'package:koton/features/auth/presentation/forms/login_form.dart';
import 'package:koton/features/auth/presentation/forms/sign_up_form.dart';
import 'package:koton/features/auth/presentation/widgets/auth_segmented_control.dart';

import '../bloc/auth_bloc.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLoginSelected = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Gap.h24,
                  Image.asset(ImagesPaths.koton, width: 171.w, height: 50.h),
                  Gap.h(29),
                  AuthSegmentedControl(
                    isLoginSelected: isLoginSelected,
                    onChanged: (value) {
                      setState(() {
                        isLoginSelected = value;
                      });
                    },
                  ),
                  Gap.h24,
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Welcome to the Koton loyalty system!",
                      style: AppTextThemes.notoSans.bodyLarge?.withColor(
                        AppColors.mutedForeground,
                      ),
                    ),
                  ),
                  if (isLoginSelected)
                    LoginForm(),
                  if (!isLoginSelected)
                    SignUpForm()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
