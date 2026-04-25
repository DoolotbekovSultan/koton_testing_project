import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'app_butoon_variant.dart';
import 'app_button_visual_state.dart';
import 'app_button_variant_extension.dart';



class ButtonColors {
  final Color normal;
  final Color hover;
  final Color loading;
  final Color disabled;

  const ButtonColors({
    required this.normal,
    required this.hover,
    required this.loading,
    required this.disabled,
  });
}

enum AppButtonSize {
  sm,
  md,
  lg,
}
class AppButton extends StatelessWidget {
  final String? label;
  final Widget? icon;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isIconOnly;

  const AppButton({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.isLoading = false,
    this.isIconOnly = false,
  });

  AppButtonVisualState get _visualState {
    if (onPressed == null) return AppButtonVisualState.disabled;
    if (isLoading) return AppButtonVisualState.loading;
    return AppButtonVisualState.normal;
  }

  double get _height {
    switch (size) {
      case AppButtonSize.sm:
        return 32;
      case AppButtonSize.md:
        return 40;
      case AppButtonSize.lg:
        return 48;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stateStyle = variant.resolve(_visualState);
    final radius = BorderRadius.circular(10);

    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(stateStyle.foregroundColor),
            ),
          )
        else if (icon != null)
          IconTheme(
            data: IconThemeData(color: stateStyle.foregroundColor),
            child: icon!,
          ),
        if ((isLoading || icon != null) && label != null)
          const SizedBox(width: 8),
        if (label != null)
          Text(
            label!,
            style: TextStyle(color: stateStyle.foregroundColor),
          ),
      ],
    );

    return SizedBox(
      height: _height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: radius,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: stateStyle.borderColor != null
                  ? Border.all(color: stateStyle.borderColor!)
                  : null,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                ...stateStyle.backgroundLayers.map(
                      (layer) => DecoratedBox(
                    decoration: BoxDecoration(
                      color: layer.color,
                      borderRadius: radius,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isIconOnly ? 0 : 16.w,
                  ),
                  child: Center(child: child),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}