import 'package:flutter/material.dart';

abstract final class AppColors {
  // base
  static const basePrimary = Color(0xFF18181B);
  static const background = Color(0xFFFFFFFF);
  static const background1 = Color(0xFFFAFAFA);
  static const foreground = Color(0xFF020617);
  static const border = Color(0xFFE2E8F0);
  static const muted = Color(0xFFF1F5F9);
  static const mutedForeground = Color(0xFF64748B);

  // primary
  static const primary = Color(0xFF0F172A);
  static const primaryForeground = Color(0xFFF8FAFC);
  static const hoverPrimary = Color(0xFF1E293B);

  // destructive
  static const destructive = Color(0xFFDC2626);
  static const borderDestructive50 = Color(0xFFFECACA);
  static const hoverDestructive20 = Color(0x33DC2626);
  static const bgDestructive10 = Color(0x1ADC2626);

  // success
  static const success = Color(0xFF16A34A);

  // extra
  static const blue = Color(0xFF007AFF);

  // alpha backgrounds
  static const bgMuted40 = Color(0x66F1F5F9);
  static const bgMuted50 = Color(0x80F1F5F9);
}