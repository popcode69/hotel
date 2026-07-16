import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/primary_button.dart';
import 'payment_controller.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<PaymentController>()) {
      Get.put(PaymentController());
    }

    final booking = controller.bookingDetails;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout Payment'),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 24.h),
              
              // Secure Payment Shield Icon
              Icon(
                Icons.security_rounded,
                size: 72.r,
                color: AppColors.accent,
              ),
              SizedBox(height: 16.h),
              Text(
                'Secure Checkout Payment',
                style: AppTextStyles.titleLarge,
              ),
              Text(
                'Transactions are encrypted & secure',
                style: AppTextStyles.bodySmall,
              ),
              SizedBox(height: 36.h),

              // Booking breakdown card
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.border, width: 0.5.r),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Hotel Stay', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
                        Text(booking.hotel.name, style: AppTextStyles.labelLarge),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Selected Room', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
                        Text(booking.room.name, style: AppTextStyles.labelLarge),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Payment Method', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
                        Text(booking.paymentMethod, style: AppTextStyles.labelLarge.copyWith(color: AppColors.accent)),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    const Divider(),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Payable Advance (10%)',
                          style: AppTextStyles.labelLarge.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '₹${booking.advanceAmount.toInt()}',
                          style: AppTextStyles.titleLarge.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // SSL Security Logos Mock
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock, size: 14, color: AppColors.textMuted),
                  SizedBox(width: 6.w),
                  Text(
                    'SSL 256-bit Secure | PCI-DSS Compliant',
                    style: TextStyle(fontSize: 10.sp, color: AppColors.textMuted, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              SizedBox(height: 20.h),

              // Pay button
              Obx(
                () => PrimaryButton(
                  text: 'Pay ₹${booking.advanceAmount.toInt()} Now',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.processPayment(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
