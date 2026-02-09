import 'package:flutter/material.dart';

/// Application-wide constants for consistent styling and behavior
class AppConstants {
  // UI Constants
  static const double cardBorderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double cardPadding = 16.0;
  static const double productImageSize = 90.0;
  static const double productImageSpacing = 12.0;
  static const int maxVisibleProducts = 4;

  // Animation Constants
  static const Duration expansionDuration = Duration(milliseconds: 300);
  static const Curve expansionCurve = Curves.easeInOut;

  // Colors
  static const Color cardBackgroundColor = Color(0xFFF5F5F5);
  static const Color expandedCardColor = Colors.white;
  static const Color primaryTextColor = Colors.black87;
  static const Color overlayBackgroundColor = Colors.black54;
  static const Color overlayTextColor = Colors.white;

  // Text Styles
  static const TextStyle collectionTitleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: primaryTextColor,
  );

  static const TextStyle overlayTextStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: overlayTextColor,
  );
}
