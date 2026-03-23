import 'package:flutter/cupertino.dart';
import 'app_colors.dart';

abstract class AppTextStyles {
  // SF Pro is the system font on iOS — CupertinoTheme uses it automatically.
  // All sizes follow WhatsApp iOS spec.

  static const TextStyle chatName = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    color: AppColors.iosLabel,
  );

  static const TextStyle lastMessage = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.iosSecondaryLabel,
    letterSpacing: -0.2,
  );

  static const TextStyle timestamp = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.iosSecondaryLabel,
    letterSpacing: -0.1,
  );

  static const TextStyle unreadCount = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.unreadBadgeText,
  );

  static const TextStyle navBarTitle = TextStyle(
    fontFamily: '.SF Pro Display',
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    color: AppColors.iosLabel,
  );

  static const TextStyle navBarAction = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: AppColors.whatsappGreen,
    letterSpacing: -0.2,
  );

  static const TextStyle messageSent = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.iosLabel,
    letterSpacing: -0.2,
  );

  static const TextStyle messageReceived = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.iosLabel,
    letterSpacing: -0.2,
  );

  static const TextStyle messageTime = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.iosSecondaryLabel,
  );

  static const TextStyle contactName = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    color: AppColors.iosLabel,
  );

  static const TextStyle contactStatus = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.iosSecondaryLabel,
    letterSpacing: -0.1,
  );

  static const TextStyle inputText = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.iosLabel,
    letterSpacing: -0.2,
  );

  static const TextStyle inputHint = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.iosPlaceholder,
    letterSpacing: -0.2,
  );

  static const TextStyle sectionHeader = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.iosSecondaryLabel,
    letterSpacing: -0.1,
  );

  static const TextStyle callName = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.4,
    color: AppColors.iosLabel,
  );

  static const TextStyle callDetail = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.iosSecondaryLabel,
    letterSpacing: -0.1,
  );

  static const TextStyle tabBarLabel = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );
}
