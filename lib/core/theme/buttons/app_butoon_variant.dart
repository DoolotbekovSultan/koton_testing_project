import 'package:flutter/material.dart';

import '../app_colors.dart';
import 'app_button_visual_state.dart';
import 'button_states.dart';

enum AppButtonVariant {
  primary(
    ButtonStates(
      normal: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(AppColors.basePrimary),
        ],
        foregroundColor: Colors.white,
      ),
      hover: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(AppColors.basePrimary),
        ],
        foregroundColor: Colors.white,
      ),
      loading: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(AppColors.basePrimary),
          ButtonLayer(Color(0x1AFFFFFF)), // белый 10%
        ],
        foregroundColor: Colors.white,
      ),
      disabled: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(AppColors.basePrimary),
          ButtonLayer(Color(0x1AFFFFFF)), // белый 10%
        ],
        foregroundColor: Colors.white54,
      ),
    ),
  );

  final ButtonStates states;

  const AppButtonVariant(this.states);
}