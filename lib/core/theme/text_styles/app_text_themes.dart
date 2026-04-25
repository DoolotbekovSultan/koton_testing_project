import 'app_font_families.dart';
import 'app_typography.dart';

abstract final class AppTextThemes {
  static final notoSans = AppTypography.create(
    fontFamily: AppFontFamilies.notoSans,
  );
}