import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/empty_widget.dart';
import '../../app/widgets/shimmer_loading.dart';
import 'hotel_list_controller.dart';
import 'widgets/hotel_card.dart';
import 'widgets/hotel_filter_sheet.dart';

class HotelListView extends GetView<HotelListController> {
  const HotelListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HotelListController>()) {
      Get.put(HotelListController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Explore Hotels'),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 12.h),
              
              // Search Input Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search_rounded, color: AppColors.textMuted),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: TextField(
                              controller: controller.searchController,
                              style: AppTextStyles.bodyLarge,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                                hintText: 'Where do you want to stay?',
                                hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textLight),
                              ),
                              onSubmitted: (_) => controller.fetchHotels(),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              controller.searchController.clear();
                              controller.fetchHotels();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                 /* SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: () {
                      Get.bottomSheet(
                        const HotelFilterSheet(),
                        isScrollControlled: true,
                        enableDrag: true,
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),*/
                ],
              ),
              SizedBox(height: 12.h),

              // Select Rooms and Guests row
              GestureDetector(
                onTap: () => _showRoomsGuestsBottomSheet(context),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.people_outline_rounded, color: AppColors.primary),
                      SizedBox(width: 12.w),
                      Obx(() => Text(
                            '${controller.appliedRooms.value} Room${controller.appliedRooms.value > 1 ? "s" : ""}, '
                            '${controller.appliedAdults.value + controller.appliedChildren.value} Guest${(controller.appliedAdults.value + controller.appliedChildren.value) > 1 ? "s" : ""}',
                            style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                          )),
                      const Spacer(),
                      const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textMuted),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Filter Indicators Row (Only show if filters are applied)
              Obx(() {
                final isPriceFiltered = controller.appliedMinPrice.value > 0 || controller.appliedMaxPrice.value < 15000;
                final isRatingFiltered = controller.appliedRating.value > 0;
                final isDistFiltered = controller.appliedDistance.value < 10;
                final isFacFiltered = controller.appliedFacilities.isNotEmpty;
                final isGuestsFiltered = controller.appliedRooms.value > 1 ||
                    controller.appliedAdults.value != 2 ||
                    controller.appliedChildren.value > 0 ||
                    controller.appliedTravellingForWork.value ||
                    controller.appliedTravellingWithPets.value;

                if (!isPriceFiltered && !isRatingFiltered && !isDistFiltered && !isFacFiltered && !isGuestsFiltered) {
                  return const SizedBox.shrink();
                }

                return Container(
                  height: 32.h,
                  margin: EdgeInsets.only(bottom: 12.h),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      if (isPriceFiltered)
                        _buildFilterTag('Price: ₹${controller.appliedMinPrice.value.toInt()} - ₹${controller.appliedMaxPrice.value.toInt()}'),
                      if (isRatingFiltered)
                        _buildFilterTag('Rating: ${controller.appliedRating.value}★+'),
                      if (isDistFiltered)
                        _buildFilterTag('Distance: < ${controller.appliedDistance.value.toStringAsFixed(1)}km'),
                      if (isFacFiltered)
                        _buildFilterTag('Facilities (${controller.appliedFacilities.length})'),
                      if (controller.appliedRooms.value > 1)
                        _buildFilterTag('Rooms: ${controller.appliedRooms.value}'),
                      if (controller.appliedAdults.value != 2 || controller.appliedChildren.value > 0)
                        _buildFilterTag('Guests: ${controller.appliedAdults.value + controller.appliedChildren.value}'),
                      if (controller.appliedTravellingForWork.value)
                        _buildFilterTag('Work Travel'),
                      if (controller.appliedTravellingWithPets.value)
                        _buildFilterTag('Pets Allowed'),
                      TextButton(
                        onPressed: () => controller.clearFilters(),
                        child: const Text('Reset All', style: TextStyle(color: AppColors.primary)),
                      ),
                    ],
                  ),
                );
              }),

              // List of Hotels
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return ListView.builder(
                      itemCount: 4,
                      itemBuilder: (_, __) => const ShimmerHotelCard(),
                    );
                  }
                  if (controller.hotelsList.isEmpty) {
                    return const EmptyWidget(
                      title: 'No Hotels Found',
                      description: 'We couldn\'t find any hotels matching your search or filters. Try adjusting your settings.',
                      icon: Icons.search_off_rounded,
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.hotelsList.length,
                    itemBuilder: (context, index) {
                      return HotelCard(hotel: controller.hotelsList[index]);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      margin: EdgeInsets.only(right: 8.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 11.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _showRoomsGuestsBottomSheet(BuildContext context) {
    controller.tempRooms.value = controller.appliedRooms.value;
    controller.tempAdults.value = controller.appliedAdults.value;
    controller.tempChildren.value = controller.appliedChildren.value;
    controller.tempTravellingForWork.value = controller.appliedTravellingForWork.value;
    controller.tempTravellingWithPets.value = controller.appliedTravellingWithPets.value;

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
        ),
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
              'Select rooms and guests',
              style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24.h),

            // Rooms Row
            _buildCountRow(
              'Rooms',
              null,
              controller.tempRooms,
              min: 1,
              max: 10,
            ),
            SizedBox(height: 16.h),

            // Adults Row
            _buildCountRow(
              'Adults',
              null,
              controller.tempAdults,
              min: 1,
              max: 20,
            ),
            SizedBox(height: 16.h),

            // Children Row
            _buildCountRow(
              'Children',
              'Ages 0 - 17',
              controller.tempChildren,
              min: 0,
              max: 10,
            ),
            SizedBox(height: 24.h),

            // Travelling for work Switch Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Travelling for work?',
                  style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                ),
                Obx(() => Switch(
                      value: controller.tempTravellingForWork.value,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        controller.tempTravellingForWork.value = val;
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
                      value: controller.tempTravellingWithPets.value,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        controller.tempTravellingWithPets.value = val;
                      },
                    )),
              ],
            ),
            SizedBox(height: 32.h),

            // Apply Button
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
                  controller.applyRoomsGuests();
                  Get.back();
                },
                child: Text(
                  'Apply',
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
