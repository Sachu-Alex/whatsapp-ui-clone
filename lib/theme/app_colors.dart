import 'package:flutter/cupertino.dart';

abstract class AppColors {
  // WhatsApp brand
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color whatsappGreenDark = Color(0xFF128C7E);
  static const Color whatsappTeal = Color(0xFF075E54);

  // Message bubbles
  static const Color sentBubble = Color(0xFFDCF8C6);
  static const Color receivedBubble = Color(0xFFFFFFFF);
  static const Color chatBackground = Color(0xFFEFE7DD);

  // iOS system colours
  static const Color iosBackground = Color(0xFFF2F2F7);
  static const Color iosGroupedBackground = Color(0xFFEFEFF4);
  static const Color iosSeparator = Color(0xFFC6C6C8);
  static const Color iosLabel = Color(0xFF000000);
  static const Color iosSecondaryLabel = Color(0xFF8E8E93);
  static const Color iosTertiaryLabel = Color(0xFFC7C7CC);
  static const Color iosPlaceholder = Color(0xFFC7C7CC);
  static const Color iosFill = Color(0xFF787880);
  static const Color iosSystemGrey6 = Color(0xFFF2F2F7);
  static const Color iosSystemGrey5 = Color(0xFFE5E5EA);
  static const Color iosSystemGrey4 = Color(0xFFD1D1D6);

  // Surfaces
  static const Color navBarBackground = Color(0xFFF9F9F9);
  static const Color searchBarFill = Color(0xFFE9E9EB);
  static const Color inputBarBackground = Color(0xFFF6F6F6);
  static const Color inputFieldFill = Color(0xFFFFFFFF);

  // Status / call indicators
  static const Color incomingCall = Color(0xFF34C759);
  static const Color outgoingCall = Color(0xFF25D366);
  static const Color missedCall = Color(0xFFFF3B30);

  // Unread badge
  static const Color unreadBadge = Color(0xFF25D366);
  static const Color unreadBadgeText = Color(0xFFFFFFFF);
  static const Color mutedBadge = Color(0xFF8E8E93);
}
