import 'package:flutter/material.dart';

/// ChurchVitals color palette
/// Professional, trustworthy, ministry-focused
abstract class AppColors {
  // --- Brand ---
  static const primary = Color(0xFF1A56A0); // Deep church blue
  static const primaryLight = Color(0xFF3D7DCA);
  static const primaryDark = Color(0xFF0D3A6E);

  // --- Secondary / Accent ---
  static const accent = Color(0xFFF5A623); // Warm gold — warmth & hope
  static const accentLight = Color(0xFFFFC55A);

  // --- Surface ---
  static const background = Color(0xFFF4F6FB);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFEDF2FB);
  static const cardShadow = Color(0x14000000);

  // --- Semantic ---
  static const success = Color(0xFF2E7D32);
  static const successLight = Color(0xFFE8F5E9);
  static const warning = Color(0xFFF57C00);
  static const warningLight = Color(0xFFFFF3E0);
  static const error = Color(0xFFC62828);
  static const errorLight = Color(0xFFFFEBEE);

  // --- Sync state ---
  static const synced = Color(0xFF2E7D32);
  static const pending = Color(0xFFF57C00);
  static const offline = Color(0xFF757575);

  // --- Text ---
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);
  static const textDisabled = Color(0xFFD1D5DB);
  static const textOnPrimary = Color(0xFFFFFFFF);
}
