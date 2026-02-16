import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add 'intl' package to pubspec.yaml

class FormatUtils {
  /// Capitalize first letter (Equivalent to your TS capitalizeFirstLetter)
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return "${text[0].toUpperCase()}${text.substring(1)}";
  }

  /// Format Date (Equivalent to your TS formatDate)
  /// Uses the 'intl' package for consistent formatting
  static String formatDate(String dateString) {
    try {
      final DateTime date = DateTime.parse(dateString);
      return DateFormat('MMM d, yyyy').format(date); // e.g., "Oct 24, 2026"
    } catch (e) {
      return "";
    }
  }

  /// Get Status Color (Equivalent to your TS getStatusColor)
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "delivered":
        return const Color(0xFF10B981);
      case "shipped":
        return const Color(0xFF3B82F6);
      case "pending":
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF666666);
    }
  }
}