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
        foregroundColor: AppColors.background1,
      ),
      hover: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(AppColors.basePrimary),
        ],
        foregroundColor: AppColors.background1,
      ),
      loading: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(AppColors.basePrimary),
          ButtonLayer(Color(0x1AFFFFFF)), // белый 10%
        ],
        foregroundColor: AppColors.background1
      ),
      disabled: ButtonStateStyle(
        backgroundLayers: [
          ButtonLayer(Color(0xFF7d7d7d)), // белый 10%
        ],
        foregroundColor: AppColors.background1,
      ),
    ),
  );

  final ButtonStates states;

  const AppButtonVariant(this.states);
}