import 'package:flutter/material.dart';

/// Centralized dynamic color definitions for the app.
/// Supports both light and dark mode.
class DynamicColors {
  // Seed colors for Material 3 dynamic theming
  static const Color seedLight = Color(0xFF7C3AED); // Vibrant purple (light)
  static const Color seedDark = Color(0xFF8B5CF6); // Vibrant purple (dark)

  // Gradients
  static const List<Color> gradientLight = [
    Color(0xFF7C3AED),
    Color(0xFF06B6D4),
    Color(0xFFEC4899),
  ];
  static const List<Color> gradientDark = [
    Color(0xFF8B5CF6),
    Color(0xFF22D3EE),
    Color(0xFFF472B6),
  ];

  // Glassmorphic backgrounds
  static Color glassBackground(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1E293B).withOpacity(0.8)
          : Colors.white.withOpacity(0.8);

  // Card color
  static Color card(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1E293B).withOpacity(0.8)
          : Colors.white.withOpacity(0.8);

  // Input fill color
  static Color inputFill(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1E293B).withOpacity(0.8)
          : Colors.white.withOpacity(0.9);

  // Bubble painter color
  static Color bubble(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.white.withOpacity(0.1)
          : Colors.white.withOpacity(0.08);

  // TabBar gradient
  static List<Color> tabBarGradient(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? [const Color(0xFF8B5CF6), const Color(0xFF22D3EE)]
          : [const Color(0xFF7C3AED), const Color(0xFF06B6D4)];

  // Glassmorphic border
  static Color glassBorder(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.white.withOpacity(0.1)
          : Theme.of(context).colorScheme.primary.withOpacity(0.1);

  // Text field hint color
  static Color hintText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.white.withOpacity(0.5)
          : Colors.black.withOpacity(0.5);
}
