import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/widgets/primary_button.dart';
import '../hotel_list_controller.dart';

class HotelFilterSheet extends StatelessWidget {
  const HotelFilterSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HotelListController>();
    controller.resetTempFilters(); // Sync temp states with current applied values

    return SafeArea(
      bottom: true,
      child: Container(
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
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filters',
                  style: AppTextStyles.displaySmall.copyWith(fontSize: 22.sp),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const Divider(),
            SizedBox(height: 16.h),

            // Scrollable Filter Sections
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sort Section
                    Text('Sort By', style: AppTextStyles.labelLarge),
                    SizedBox(height: 10.h),
                    Obx(
                      () => Wrap(
                        spacing: 8.w,
                        runSpacing: 4.h,
                        children: controller.sortOptions.map((opt) {
                          final isSelected = controller.tempSortOption.value == opt;
                          return ChoiceChip(
                            label: Text(opt),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : AppColors.textDark,
                            ),
                            onSelected: (_) => controller.tempSortOption.value = opt,
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Price Range Section
                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Price Range', style: AppTextStyles.labelLarge),
                          Text(
                            '₹${controller.minPrice.value.toInt()} - ₹${controller.maxPrice.value.toInt()}${controller.maxPrice.value >= 15000 ? "+" : ""}',
                            style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () => RangeSlider(
                        values: RangeValues(controller.minPrice.value, controller.maxPrice.value),
                        min: 0,
                        max: 15000,
                        divisions: 30,
                        activeColor: AppColors.primary,
                        inactiveColor: AppColors.border,
                        onChanged: (values) {
                          controller.minPrice.value = values.start;
                          controller.maxPrice.value = values.end;
                        },
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Distance Section
                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Maximum Distance', style: AppTextStyles.labelLarge),
                          Text(
                            '${controller.distanceFilter.value.toStringAsFixed(1)} km',
                            style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () => Slider(
                        value: controller.distanceFilter.value,
                        min: 1,
                        max: 10,
                        divisions: 18,
                        activeColor: AppColors.primary,
                        inactiveColor: AppColors.border,
                        onChanged: (val) {
                          controller.distanceFilter.value = val;
                        },
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Rating Filter Section
                    Text('Minimum Rating', style: AppTextStyles.labelLarge),
                    SizedBox(height: 10.h),
                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [0.0, 3.0, 4.0, 4.5].map((ratingVal) {
                          final isSelected = controller.ratingFilter.value == ratingVal;
                          final label = ratingVal == 0.0 ? 'Any' : '$ratingVal★+';
                          return ChoiceChip(
                            label: Text(label),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : AppColors.textDark,
                            ),
                            onSelected: (_) => controller.ratingFilter.value = ratingVal,
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Facilities Section
                    Text('Facilities', style: AppTextStyles.labelLarge),
                    SizedBox(height: 10.h),
                    Obx(
                      () => Wrap(
                        spacing: 8.w,
                        runSpacing: 4.h,
                        children: controller.allFilterFacilities.map((fac) {
                          final isSelected = controller.tempFacilities.contains(fac);
                          return FilterChip(
                            label: Text(fac),
                            selected: isSelected,
                            selectedColor: AppColors.primary.withOpacity(0.2),
                            checkmarkColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: isSelected ? AppColors.primary : AppColors.textDark,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                            onSelected: (_) => controller.toggleFacility(fac),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),

            // Action Buttons Row
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    text: 'Clear All',
                    onPressed: () {
                      controller.clearFilters();
                      Get.back();
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: PrimaryButton(
                    text: 'Apply Filters',
                    onPressed: () {
                      controller.applyFilters();
                      Get.back();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
