import 'package:flutter/material.dart';

class ButtonLayer {
  final Color color;

  const ButtonLayer(this.color);
}

class ButtonStateStyle {
  final List<ButtonLayer> backgroundLayers;
  final Color foregroundColor;
  final Color? borderColor;

  const ButtonStateStyle({
    required this.backgroundLayers,
    required this.foregroundColor,
    this.borderColor,
  });

  Color? get flatBackgroundColor {
    if (backgroundLayers.length == 1) {
      return backgroundLayers.first.color;
    }
    return null;
  }
}

class ButtonStates {
  final ButtonStateStyle normal;
  final ButtonStateStyle hover;
  final ButtonStateStyle loading;
  final ButtonStateStyle disabled;

  const ButtonStates({
    required this.normal,
    required this.hover,
    required this.loading,
    required this.disabled,
  });
}