import 'package:material_ui/material_ui.dart';

class AppColors {
  // --- Brand & Accent Colors ---
  static const Color primary = Color(0xFF4338CA); // Deep indigo (header, buttons, active tabs)
  static const Color primaryDark = Color(0xFF312E81); // Deeper indigo for gradient/emphasis
  static const Color primaryLight = Color(0xFFE0E7FF); // Soft lavender tint (empty-state icon circle)
  static const Color secondary = Color(0xFFF59E0B); // Warm amber/gold (Login button, FAB, TS avatar)

  // --- Backgrounds & Surfaces ---
  static const Color background = Color(0xFFF7F7FC); // Soft off-white / lavender-tinted screen bg
  static const Color surface = Color(0xFFFFFFFF); // Pure white (cards, inputs, stat pills, bottom bar)
  static const Color surfaceSubtle = Color(0xFFF8F9FC); // Subtle pill/field tint

  // --- Text & Icons ---
  static const Color textPrimary = Color(0xFF111827); // Dark slate/charcoal for headings & titles
  static const Color textSecondary = Color(0xFF6B7280); // Muted grey for subtitles & metadata
  static const Color textOnDark = Color(0xFFFFFFFF); // White text over indigo/amber

  // --- Borders & Status Badges ---
  static const Color border = Color(0xFFE5E7EB); // Light grey outline/divider
  static const Color pendingBg = Color(0xFFFEF3C7); // Soft warm cream/amber pill background
  static const Color pendingText = Color(0xFFB45309); // Amber-brown text for "Pending"
  static const Color doneBg = Color(0xFFDCFCE7); // Soft mint/green pill background
  static const Color doneText = Color(0xFF15803D); // Forest/emerald green text for "Done"
}