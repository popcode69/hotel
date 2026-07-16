import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/network_image_widget.dart';
import '../../app/widgets/primary_button.dart';
import '../../app/widgets/rating_widget.dart';
import 'hotel_detail_controller.dart';

class HotelDetailView extends GetView<HotelDetailController> {
  const HotelDetailView({Key? key}) : super(key: key);

  IconData _getFacilityIcon(String key) {
    switch (key) {
      case 'pool':
        return Icons.pool_rounded;
      case 'wifi':
        return Icons.wifi_rounded;
      case 'fitness_center':
        return Icons.fitness_center_rounded;
      case 'restaurant':
        return Icons.restaurant_rounded;
      case 'local_laundry_service':
        return Icons.local_laundry_service_rounded;
      case 'local_parking':
        return Icons.local_parking_rounded;
      case 'free_breakfast':
        return Icons.free_breakfast_rounded;
      case 'pets':
        return Icons.pets_rounded;
      case 'ac_unit':
        return Icons.ac_unit_rounded;
      default:
        return Icons.star_border_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HotelDetailController>()) {
      Get.put(HotelDetailController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }

        final hotel = controller.hotel.value;
        if (hotel == null) {
          return const Center(child: Text('Hotel details could not be found.'));
        }

        return Stack(
          children: [
            // Scrollable details
            CustomScrollView(
              slivers: [
                // Collapsible Image App Bar
                SliverAppBar(
                  expandedHeight: 280.h,
                  floating: false,
                  pinned: true,
                  leading: Padding(
                    padding: EdgeInsets.all(8.r),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.textDark,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ),
                  actions: [
                    Padding(
                      padding: EdgeInsets.all(8.r),
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.textDark,
                        child: IconButton(
                          icon: const Icon(Icons.share_outlined, size: 18),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      children: [
                        CarouselSlider(
                          options: CarouselOptions(
                            height: 310.h,
                            viewportFraction: 1.0,
                            enableInfiniteScroll: true,
                            onPageChanged: (index, _) {
                              controller.activeSliderIndex.value = index;
                            },
                          ),
                          items: hotel.images.map((url) {
                            return Hero(
                              tag: 'hotel_img_${hotel.id}',
                              child: NetworkImageWidget(
                                imageUrl: url,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            );
                          }).toList(),
                        ),
                        // Indicator dots overlay
                        Positioned(
                          bottom: 20.h,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: hotel.images.asMap().entries.map((entry) {
                              return Obx(
                                () => Container(
                                  width: 8.w,
                                  height: 8.w,
                                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: controller.activeSliderIndex.value == entry.key
                                        ? AppColors.primary
                                        : Colors.white.withOpacity(0.5),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Hotel Details Container
                SliverList(
                  delegate: SliverChildListDelegate([
                    Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name & Category
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Text(
                                  hotel.category,
                                  style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded, color: AppColors.secondary, size: 20),
                                  SizedBox(width: 4.w),
                                  Text(
                                    hotel.rating.toString(),
                                    style: AppTextStyles.titleSmall,
                                  ),
                                  Text(
                                    ' (${hotel.reviewCount} reviews)',
                                    style: AppTextStyles.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            hotel.name,
                            style: AppTextStyles.displaySmall,
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, color: AppColors.primary, size: 16),
                              SizedBox(width: 4.w),
                              Text(
                                hotel.location,
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                '•   ${hotel.distance} km from center',
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          const Divider(),
                          SizedBox(height: 20.h),

                          // Rooms & Guests Selection
                          Text('Rooms & Guests Selection', style: AppTextStyles.titleMedium),
                          SizedBox(height: 10.h),
                          GestureDetector(
                            onTap: () => _showRoomsGuestsBottomSheet(context),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.people_outline_rounded, color: AppColors.primary),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Obx(() => Text(
                                          '${controller.roomsCount.value} Room${controller.roomsCount.value > 1 ? "s" : ""}, '
                                          '${controller.adultsCount.value + controller.childrenCount.value} Guest${(controller.adultsCount.value + controller.childrenCount.value) > 1 ? "s" : ""}',
                                          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                                        )),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          const Divider(),
                          SizedBox(height: 20.h),

                          // Description
                          Text('About Hotel', style: AppTextStyles.titleMedium),
                          SizedBox(height: 8.h),
                          Text(
                            hotel.description,
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted, height: 1.5),
                          ),
                          SizedBox(height: 20.h),
                          const Divider(),
                          SizedBox(height: 20.h),

                          // Facilities
                          Text('Facilities', style: AppTextStyles.titleMedium),
                          SizedBox(height: 12.h),
                          Wrap(
                            spacing: 12.w,
                            runSpacing: 10.h,
                            children: hotel.facilities.map((fac) {
                              return Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(color: AppColors.border, width: 0.5.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(_getFacilityIcon(fac.iconKey), color: AppColors.primary, size: 18),
                                    SizedBox(width: 6.w),
                                    Text(fac.name, style: AppTextStyles.bodyMedium),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 20.h),
                          const Divider(),
                          SizedBox(height: 20.h),


                          // Reviews Section
                          Text('Reviews', style: AppTextStyles.titleMedium),
                          SizedBox(height: 12.h),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: hotel.reviews.length,
                            itemBuilder: (context, index) {
                              final review = hotel.reviews[index];
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                padding: EdgeInsets.all(12.r),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(color: AppColors.border, width: 0.5.r),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 18.r,
                                          backgroundImage: NetworkImage(review.userAvatar),
                                        ),
                                        SizedBox(width: 8.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(review.userName, style: AppTextStyles.labelLarge),
                                              Text(review.date, style: AppTextStyles.labelSmall),
                                            ],
                                          ),
                                        ),
                                        RatingWidget(rating: review.rating, itemSize: 14),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      review.comment,
                                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 80.h), // Spacing for bottom purchase bar
                        ],
                      ),
                    ),
                  ]),
                ),
              ],
            ),

            // Fixed Bottom booking bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Price', style: AppTextStyles.bodySmall),
                            Obx(
                              () => Text(
                                controller.selectedRoom.value != null
                                    ? '₹${controller.selectedRoom.value!.price.toInt()}'
                                    : 'Room Price',
                                style: AppTextStyles.titleLarge.copyWith(color: AppColors.primary),
                              ),
                            ),
                            Text('/ night', style: AppTextStyles.bodySmall),
                          ],
                        ),
                        PrimaryButton(
                          text: 'Book Now',
                          width: 180.w,
                          onPressed: () => controller.proceedToBooking(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  void _showRoomsGuestsBottomSheet(BuildContext context) {
    final tempRooms = controller.roomsCount.value.obs;
    final tempAdults = controller.adultsCount.value.obs;
    final tempChildren = controller.childrenCount.value.obs;
    final tempTravellingForWork = controller.isTravellingForWork.value.obs;
    final tempTravellingWithPets = controller.isTravellingWithPets.value.obs;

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
              tempRooms,
              min: 1,
              max: 10,
            ),
            SizedBox(height: 16.h),

            // Adults Row
            _buildCountRow(
              'Adults',
              null,
              tempAdults,
              min: 1,
              max: 20,
            ),
            SizedBox(height: 16.h),

            // Children Row
            _buildCountRow(
              'Children',
              'Ages 0 - 17',
              tempChildren,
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
                      value: tempTravellingForWork.value,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        tempTravellingForWork.value = val;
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
                      value: tempTravellingWithPets.value,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        tempTravellingWithPets.value = val;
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
                  controller.applyRoomsGuests(
                    tempRooms.value,
                    tempAdults.value,
                    tempChildren.value,
                    tempTravellingForWork.value,
                    tempTravellingWithPets.value,
                  );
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
