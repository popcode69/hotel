import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';

class UrlLauncherHelper {
  UrlLauncherHelper._();

  /// Launches the system phone dialer with the specified [phoneNumber].
  static Future<void> makePhoneCall(String phoneNumber) async {
    // Remove any spaces or special formatting from phone number for the URI path
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'\s+'), '');
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: cleanPhone,
    );

    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        _showErrorSnackBar(phoneNumber);
      }
    } catch (e) {
      _showErrorSnackBar(phoneNumber);
    }
  }

  static void _showErrorSnackBar(String phoneNumber) {
    Get.snackbar(
      'Cannot Place Call',
      'This device does not support placing phone calls, or dialer is unavailable. Number: $phoneNumber',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
    );
  }
}
