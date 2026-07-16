import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/utils/url_launcher_helper.dart';
import '../../app/widgets/primary_button.dart';
import '../../domain/entities/booking_entities.dart';
import '../dashboard/dashboard_controller.dart';

class BookingSuccessView extends StatelessWidget {
  const BookingSuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final booking = Get.arguments as BookingEntity?;
    final df = DateFormat('dd MMM yyyy');

    if (booking == null) {
      return const Scaffold(
        body: Center(child: Text('Invalid Booking Session')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // Success Animation / Icon
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  size: 80.r,
                  color: AppColors.success,
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Booking Confirmed!',
                style: AppTextStyles.displaySmall,
              ),
              SizedBox(height: 8.h),
              Text(
                'Thank you for booking with StarHotels. Your reservation has been successfully confirmed.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
              ),
              SizedBox(height: 36.h),

              // Summarized details
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.border, width: 0.5.r),
                ),
                child: Column(
                  children: [
                    _buildRow('Booking ID', booking.id),
                    SizedBox(height: 10.h),
                    _buildRow('Hotel', booking.hotel.name),
                    SizedBox(height: 10.h),
                    _buildClickablePhoneRow('Hotel Contact', booking.hotel.phone),
                    SizedBox(height: 10.h),
                    _buildRow('Room Type', booking.room.name),
                    SizedBox(height: 10.h),
                    _buildRow('Dates', '${df.format(booking.checkInDate)} - ${df.format(booking.checkOutDate)}'),
                    SizedBox(height: 10.h),
                    _buildRow('Advance Paid (10%)', '₹${booking.advanceAmount.toInt()}', isPaid: true),
                    SizedBox(height: 10.h),
                    _buildRow('Counter Payment (90%)', '₹${booking.remainingAmount.toInt()}'),
                  ],
                ),
              ),
              const Spacer(),

              // View details button (takes to booking detail to add laundry or food)
              PrimaryButton(
                text: 'Order Food / Add Services',
                backgroundColor: AppColors.secondary,
                onPressed: () {
                  Get.offAllNamed(Routes.DASHBOARD);
                  
                  // Wait for navigation stack to settle before accessing DashboardController and routing
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (Get.isRegistered<DashboardController>()) {
                      Get.find<DashboardController>().changeTabIndex(1);
                    } else {
                      final dashCtrl = Get.put(DashboardController());
                      dashCtrl.changeTabIndex(1);
                    }
                    Get.toNamed(Routes.ORDER_DETAIL, arguments: booking.id);
                  });
                },
              ),
              SizedBox(height: 12.h),

              // Back to Home
              SecondaryButton(
                text: 'Go to Home',
                onPressed: () {
                  Get.offAllNamed(Routes.DASHBOARD);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isPaid = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted)),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: isPaid ? AppColors.success : AppColors.textDark,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildClickablePhoneRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted)),
        Expanded(
          child: GestureDetector(
            onTap: () => UrlLauncherHelper.makePhoneCall(value),
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
                decoration: TextDecoration.underline,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
