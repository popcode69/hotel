import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/primary_button.dart';
import 'order_detail_controller.dart';

class OrderDetailView extends GetView<OrderDetailController> {
  const OrderDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<OrderDetailController>()) {
      Get.put(OrderDetailController());
    }

    final df = DateFormat('dd MMM yyyy');
    final tf = DateFormat('EEE, dd MMM yyyy, hh:mm a');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Booking Details'),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }

          final booking = controller.booking.value;
          if (booking == null) {
            return const Center(child: Text('Failed to load invoice details.'));
          }

          final isUpcoming = booking.status.toLowerCase() == 'upcoming';
          final isCompleted = booking.status.toLowerCase() == 'completed';
          final isCancelled = booking.status.toLowerCase() == 'cancelled';

          Color statusColor = AppColors.secondary;
          if (isCompleted) statusColor = AppColors.success;
          if (isCancelled) statusColor = AppColors.error;

          return SingleChildScrollView(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Header Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: statusColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isCancelled
                            ? Icons.cancel_outlined
                            : (isCompleted ? Icons.check_circle_outline_rounded : Icons.schedule_rounded),
                        color: statusColor,
                        size: 24.r,
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Status: ${booking.status}',
                            style: AppTextStyles.labelLarge.copyWith(color: statusColor),
                          ),
                          Text(
                            'Booked on ${tf.format(booking.bookingTime)}',
                            style: AppTextStyles.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                // Hotel Info Section
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.border, width: 0.5.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(booking.hotel.name, style: AppTextStyles.titleMedium),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: AppColors.textMuted, size: 14),
                          SizedBox(width: 4.w),
                          Text(booking.hotel.location, style: AppTextStyles.bodySmall),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      GestureDetector(
                        onTap: () => controller.callHotel(booking.hotel.phone),
                        child: Row(
                          children: [
                            const Icon(Icons.phone_outlined, color: AppColors.primary, size: 14),
                            SizedBox(width: 4.w),
                            Text(
                              booking.hotel.phone,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      const Divider(),
                      SizedBox(height: 12.h),
                      _buildInvoiceRow('Room Type', booking.room.name),
                      _buildInvoiceRow('Rooms Count', '${booking.roomsCount} Room${booking.roomsCount > 1 ? "s" : ""}'),
                      _buildInvoiceRow('Guests Details', '${booking.adultsCount} Adults • ${booking.childrenCount} Children'),
                      _buildInvoiceRow('Check-In Date', df.format(booking.checkInDate)),
                      _buildInvoiceRow('Check-Out Date', df.format(booking.checkOutDate)),
                      _buildInvoiceRow('Travelling for Work?', booking.isTravellingForWork ? 'Yes' : 'No'),
                      _buildInvoiceRow('Travelling with Pets?', booking.isTravellingWithPets ? 'Yes' : 'No'),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                // Billing Details Section
                Text('Invoice / Payment Summary', style: AppTextStyles.titleMedium),
                SizedBox(height: 10.h),
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.border, width: 0.5.r),
                  ),
                  child: Column(
                    children: [
                      _buildInvoiceRow('Room Base Price', '₹${booking.room.price.toInt()} / night'),
                      _buildInvoiceRow('Nights Count', '${booking.checkOutDate.difference(booking.checkInDate).inDays} nights'),
                      _buildInvoiceRow('GST (18%)', '₹${booking.gstAmount.toInt()}'),
                      _buildInvoiceRow('Service Charge (5%)', '₹${booking.serviceChargeAmount.toInt()}'),
                      const Divider(),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total Invoice Amount', style: AppTextStyles.labelLarge),
                          Text('₹${booking.totalAmount.toInt()}', style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary)),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                               Text('Paid Online (10% Advance)', style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600)),
                                Text('₹${booking.advanceAmount.toInt()}', style: AppTextStyles.labelLarge.copyWith(color: AppColors.secondary)),
                              ],
                            ),
                            SizedBox(height: 6.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Pay at Counter (90% Remaining)', style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600)),
                                Text('₹${booking.remainingAmount.toInt()}', style: AppTextStyles.labelLarge.copyWith(color: AppColors.textDark)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                // Add-ons Summary Section
                Text('Room Service & Add-ons', style: AppTextStyles.titleMedium),
                SizedBox(height: 10.h),
                if (booking.addOnOrder != null) ...[
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.border, width: 0.5.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Order Status: ${booking.addOnOrder!.status}', style: AppTextStyles.labelMedium.copyWith(color: AppColors.success)),
                            Text('₹${booking.addOnOrder!.totalPrice.toInt()}', style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary)),
                          ],
                        ),
                        const Divider(height: 24),
                        if (booking.addOnOrder!.foodItems.isNotEmpty) ...[
                          Text('Food Ordered:', style: AppTextStyles.labelMedium),
                          SizedBox(height: 6.h),
                          ...booking.addOnOrder!.foodItems.entries.map((entry) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 4.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('${entry.key.name} (x${entry.value})', style: AppTextStyles.bodyMedium),
                                  Text('₹${(entry.key.price * entry.value).toInt()}', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
                                ],
                              ),
                            );
                          }),
                          SizedBox(height: 12.h),
                        ],
                        if (booking.addOnOrder!.laundryItems.isNotEmpty) ...[
                          Text('Laundry Items:', style: AppTextStyles.labelMedium),
                          SizedBox(height: 6.h),
                          ...booking.addOnOrder!.laundryItems.entries.map((entry) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 4.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('${entry.key.name} (x${entry.value})', style: AppTextStyles.bodyMedium),
                                  Text('₹${(entry.key.price * entry.value).toInt()}', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
                                ],
                              ),
                            );
                          }),
                        ],
                      ],
                    ),
                  ),
                ] else ...[
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.border, width: 0.5.r),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Enhance Your Stay!',
                          style: AppTextStyles.labelLarge,
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          'Order delicious meals or request laundry/dry-cleaning services directly to your room prior to arrival.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodySmall,
                        ),
                        if (isUpcoming) ...[
                          SizedBox(height: 16.h),
                          PrimaryButton(
                            text: 'Order Add-on Services',
                            backgroundColor: AppColors.secondary,
                            onPressed: () => controller.navigateToAddServices(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],

                // Cancellations at the bottom
                if (isUpcoming) ...[
                  SizedBox(height: 36.h),
                  SecondaryButton(
                    text: 'Cancel Entire Reservation',
                    color: AppColors.error,
                    onPressed: () => controller.cancelBooking(),
                  ),
                ],
                SizedBox(height: 48.h),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildInvoiceRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
          Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              color: valueColor ?? AppColors.textDark,
              fontWeight: valueColor != null ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
