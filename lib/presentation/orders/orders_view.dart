import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/empty_widget.dart';
import '../../app/widgets/network_image_widget.dart';
import '../../domain/entities/booking_entities.dart';
import 'orders_controller.dart';

class OrdersView extends GetView<OrdersController> {
  const OrdersView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<OrdersController>()) {
      Get.put(OrdersController());
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('My Bookings'),
          automaticallyImplyLeading: false,
          bottom: TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textMuted,
            labelStyle: AppTextStyles.labelLarge,
            tabs: const [
              Tab(text: 'Upcoming'),
              Tab(text: 'Completed'),
              Tab(text: 'Cancelled'),
            ],
          ),
        ),
        body: SafeArea(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator(color: AppColors.primary));
            }
            return TabBarView(
              children: [
                _buildBookingsList(controller.upcomingBookings, 'No Upcoming Bookings', 'You don\'t have any active bookings right now. Explore and book a hotel today!'),
                _buildBookingsList(controller.completedBookings, 'No Completed Bookings', 'Your booking history is empty. Pack your bags and check out some hotels!'),
                _buildBookingsList(controller.cancelledBookings, 'No Cancelled Bookings', 'You haven\'t cancelled any bookings.', showExploreButton: false),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildBookingsList(
    List<BookingEntity> list,
    String emptyTitle,
    String emptyDesc, {
    bool showExploreButton = true,
  }) {
    if (list.isEmpty) {
      return EmptyWidget(
        title: emptyTitle,
        description: emptyDesc,
        icon: Icons.bookmark_border_rounded,
        buttonText: showExploreButton ? 'Explore Hotels' : null,
        onButtonPressed: showExploreButton ? () => Get.offAllNamed(Routes.DASHBOARD) : null,
      );
    }

    final df = DateFormat('dd MMM yyyy');

    return ListView.builder(
      padding: EdgeInsets.all(20.r),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final booking = list[index];
        final isUpcoming = booking.status.toLowerCase() == 'upcoming';

        return Container(
          margin: EdgeInsets.only(bottom: 16.h),
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.border, width: 0.5.r),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header hotel row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NetworkImageWidget(
                    imageUrl: booking.hotel.images[0],
                    width: 70.w,
                    height: 70.h,
                    borderRadius: 8.r,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.hotel.name,
                          style: AppTextStyles.labelLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            const Icon(Icons.meeting_room_outlined, color: AppColors.textMuted, size: 12),
                            SizedBox(width: 4.w),
                            Text(booking.room.name, style: AppTextStyles.bodySmall),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined, color: AppColors.textMuted, size: 12),
                            SizedBox(width: 4.w),
                            Text(
                              '${df.format(booking.checkInDate)} - ${df.format(booking.checkOutDate)}',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              const Divider(),
              SizedBox(height: 12.h),

              // Bottom details row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Booking ID', style: AppTextStyles.bodySmall),
                      Text(booking.id, style: AppTextStyles.labelLarge),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Paid Advance', style: AppTextStyles.bodySmall),
                      Text('₹${booking.advanceAmount.toInt()}', style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.toNamed(Routes.ORDER_DETAIL, arguments: booking.id),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                        side: const BorderSide(color: AppColors.border),
                        foregroundColor: AppColors.textDark,
                      ),
                      child: Text('View Details', style: TextStyle(fontSize: 13.sp)),
                    ),
                  ),
                  if (isUpcoming) ...[
                    SizedBox(width: 12.w),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => controller.cancelBooking(booking.id),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                          side: const BorderSide(color: AppColors.error),
                          foregroundColor: AppColors.error,
                        ),
                        child: Text('Cancel', style: TextStyle(fontSize: 13.sp)),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
