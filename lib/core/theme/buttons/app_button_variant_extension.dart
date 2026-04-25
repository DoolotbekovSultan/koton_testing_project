import 'app_butoon_variant.dart';
import 'app_button_visual_state.dart';
import 'button_states.dart';

extension AppButtonVariantExtension on AppButtonVariant {
  ButtonStateStyle resolve(AppButtonVisualState state) {
    switch (state) {
      case AppButtonVisualState.normal:
        return states.normal;
      case AppButtonVisualState.hover:
        return states.hover;
      case AppButtonVisualState.loading:
        return states.loading;
      case AppButtonVisualState.disabled:
        return states.disabled;
    }
  }
}