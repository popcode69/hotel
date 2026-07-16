import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import 'splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<SplashController>()) {
      Get.put(SplashController());
    }

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(32.r),
                child: Image.asset(
                  'assets/images/logo.jpg',
                  width: 200.w,
                  height: 200.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Luxury Booking At Your Fingertips',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Welcome Pure Hindu Hotels',
                style: AppTextStyles.titleLarge.copyWith(
                  color: Colors.white,
                  fontSize: 22.sp,
                ),
              ),
              SizedBox(height: 36.h),
              SizedBox(
                width: 200.w,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37), // Sophisticated Gold
                    foregroundColor: const Color(0xFF2B2B2B), // Dark text for excellent contrast
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () => _showSearchFilterBottomSheet(context),
                  child: Text(
                    'Search',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSearchFilterBottomSheet(BuildContext context) {
    Get.bottomSheet(
      SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Search Hotels',
                  style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20.h),

                // Destination Input
                Text(
                  'Destination',
                  style: AppTextStyles.titleSmall,
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: AppColors.primary),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: TextField(
                          style: AppTextStyles.bodyLarge,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                            hintText: 'Enter your destination...',
                            hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textLight),
                          ),
                          onChanged: (val) {
                            controller.destination.value = val;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                // Date picker
                Text(
                  'Check-in / Check-out Dates',
                  style: AppTextStyles.titleSmall,
                ),
                SizedBox(height: 8.h),
                GestureDetector(
                  onTap: () async {
                    final pickedRange = await showDateRangePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 90)),
                      initialDateRange: DateTimeRange(
                        start: controller.checkInDate.value,
                        end: controller.checkOutDate.value,
                      ),
                    );
                    if (pickedRange != null) {
                      controller.checkInDate.value = pickedRange.start;
                      controller.checkOutDate.value = pickedRange.end;
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_month_outlined, color: AppColors.primary),
                        SizedBox(width: 12.w),
                        Obx(() => Text(
                              '${DateFormat('dd MMM').format(controller.checkInDate.value)} - ${DateFormat('dd MMM yyyy').format(controller.checkOutDate.value)}',
                              style: AppTextStyles.bodyLarge,
                            )),
                        const Spacer(),
                        const Icon(Icons.edit_outlined, color: AppColors.textMuted, size: 18),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                // Rooms Row
                _buildCountRow(
                  'Rooms',
                  null,
                  controller.roomsCount,
                  min: 1,
                  max: 10,
                ),
                SizedBox(height: 16.h),

                // Adults Row
                _buildCountRow(
                  'Adults',
                  null,
                  controller.adultsCount,
                  min: 1,
                  max: 20,
                ),
                SizedBox(height: 16.h),

                // Children Row
                _buildCountRow(
                  'Children',
                  'Ages 0 - 17',
                  controller.childrenCount,
                  min: 0,
                  max: 10,
                ),
                SizedBox(height: 20.h),

                // Travelling for work Switch Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Travelling for work?',
                      style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Obx(() => Switch(
                          value: controller.isTravellingForWork.value,
                          activeColor: AppColors.primary,
                          onChanged: (val) {
                            controller.isTravellingForWork.value = val;
                          },
                        )),
                  ],
                ),
                SizedBox(height: 16.h),

                // Travelling with pets Switch Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Travelling with pets?',
                            style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4.h),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: AppColors.textMuted,
                                height: 1.4,
                              ),
                              children: [
                                const TextSpan(text: "Assistance animals aren't considered pets. "),
                                TextSpan(
                                  text: "Read more about travelling with assistance animals",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                    fontSize: 11.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Obx(() => Switch(
                          value: controller.isTravellingWithPets.value,
                          activeColor: AppColors.primary,
                          onChanged: (val) {
                            controller.isTravellingWithPets.value = val;
                          },
                        )),
                  ],
                ),
                SizedBox(height: 32.h),

                // Search Button
                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Get.back();
                      controller.searchHotels();
                    },
                    child: Text(
                      'Search Hotels',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildCountRow(
    String title,
    String? subtitle,
    RxInt valueRx, {
    required int min,
    required int max,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
            ),
            if (subtitle != null) ...[
              SizedBox(height: 2.h),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
              ),
            ],
          ],
        ),
        Container(
          width: 110.w,
          height: 40.h,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(6.r),
            color: AppColors.surface,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() {
                final isMin = valueRx.value <= min;
                return GestureDetector(
                  onTap: isMin
                      ? null
                      : () {
                          valueRx.value--;
                        },
                  child: Container(
                    width: 36.w,
                    height: double.infinity,
                    color: Colors.transparent,
                    child: Icon(
                      Icons.remove,
                      size: 16,
                      color: isMin ? AppColors.textLight : AppColors.textDark,
                    ),
                  ),
                );
              }),
              Obx(() => Text(
                    valueRx.value.toString(),
                    style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                  )),
              Obx(() {
                final isMax = valueRx.value >= max;
                return GestureDetector(
                  onTap: isMax
                      ? null
                      : () {
                          valueRx.value++;
                        },
                  child: Container(
                    width: 36.w,
                    height: double.infinity,
                    color: Colors.transparent,
                    child: Icon(
                      Icons.add,
                      size: 16,
                      color: isMax ? AppColors.textLight : AppColors.textDark,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
