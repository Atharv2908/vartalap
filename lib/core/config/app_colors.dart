import 'package:flutter/material.dart';

/// All color tokens extracted from the "Hello Chat" Figma UI kit.
/// Updated to match the actual Figma screenshots:
///   - Violet-purple primary (#7C4DFF)
///   - Dark charcoal backgrounds (#1E1E1E / #2A2A2A)
///   - White surfaces for light mode
abstract class AppColors {
  AppColors._();

  // ─── Brand / Primary ──────────────────────────────────────────────────────
  static const Color primary = Color(0xFF7C4DFF);        // Bright violet-purple (buttons, sent bubbles)
  static const Color primaryDark = Color(0xFF5E35B1);    // Deeper violet
  static const Color primaryLight = Color(0xFFB39DFF);   // Soft lavender tint

  // ─── Secondary ────────────────────────────────────────────────────────────
  static const Color secondary = Color(0xFF7C4DFF);      // Same violet used as accent
  static const Color secondaryDark = Color(0xFF5E35B1);
  static const Color secondaryLight = Color(0xFFEDE7FF);

  // ─── Backgrounds ──────────────────────────────────────────────────────────
  /// Light mode
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight    = Color(0xFFF4F4F4);
  static const Color cardLight       = Color(0xFFFFFFFF);

  /// Dark mode  (matches the charcoal/dark-grey in the screenshots)
  static const Color backgroundDark  = Color(0xFF1E1E1E);
  static const Color surfaceDark     = Color(0xFF2A2A2A);
  static const Color cardDark        = Color(0xFF2A2A2A);

  // ─── Chat Bubble Colors ───────────────────────────────────────────────────
  /// Sender (me) — violet-purple
  static const Color senderBubbleLight   = Color(0xFF7C4DFF);
  static const Color senderBubbleDark    = Color(0xFF7C4DFF);
  /// Receiver — light grey (light) / dark grey (dark)
  static const Color receiverBubbleLight = Color(0xFFEEEEEE);
  static const Color receiverBubbleDark  = Color(0xFF3A3A3A);

  // ─── Text ─────────────────────────────────────────────────────────────────
  static const Color textPrimaryLight   = Color(0xFF1C1C1C);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textHintLight      = Color(0xFFBDBDBD);

  static const Color textPrimaryDark    = Color(0xFFFFFFFF);
  static const Color textSecondaryDark  = Color(0xFFAAAAAA);
  static const Color textHintDark       = Color(0xFF666666);

  // ─── On-bubble text ───────────────────────────────────────────────────────
  static const Color senderBubbleText   = Color(0xFFFFFFFF);
  static const Color receiverBubbleTextLight = Color(0xFF1C1C1C);
  static const Color receiverBubbleTextDark  = Color(0xFFFFFFFF);

  // ─── Icon ─────────────────────────────────────────────────────────────────
  static const Color iconLight = Color(0xFF1C1C1C);
  static const Color iconDark  = Color(0xFFFFFFFF);

  // ─── Divider / Border ─────────────────────────────────────────────────────
  static const Color dividerLight = Color(0xFFE0E0E0);
  static const Color dividerDark  = Color(0xFF3A3A3A);

  // ─── Input Field ──────────────────────────────────────────────────────────
  static const Color inputFillLight   = Color(0xFFF4F4F4);
  static const Color inputFillDark    = Color(0xFF3A3A3A);
  static const Color inputBorderLight = Color(0xFFE0E0E0);
  static const Color inputBorderDark  = Color(0xFF4A4A4A);

  // ─── Status / Semantic ────────────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error   = Color(0xFFF44336);
  static const Color info    = Color(0xFF2196F3);

  // ─── Online Indicator ─────────────────────────────────────────────────────
  static const Color onlineGreen = Color(0xFF4CAF50);
  static const Color offlineGrey = Color(0xFF9E9E9E);

  // ─── Misc ─────────────────────────────────────────────────────────────────
  static const Color white       = Color(0xFFFFFFFF);
  static const Color black       = Color(0xFF000000);
  static const Color transparent = Colors.transparent;
}

