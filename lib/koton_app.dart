import 'package:flutter/material.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';
import 'package:koton/features/auth/presentation/pages/auth_page.dart';

import 'core/theme/app_colors.dart';

class KotonApp extends StatelessWidget {
  const KotonApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextThemes.notoSans;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.primaryForeground,
          surface: AppColors.background,
          onSurface: AppColors.foreground,
          error: AppColors.destructive,
          onError: Colors.white,
        ),
        scaffoldBackgroundColor: AppColors.background,
        dividerColor: AppColors.border,
        textTheme: textTheme,
      ),
      home: AuthPage(),
    );
  }
}