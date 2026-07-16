import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/network_image_widget.dart';
import '../../app/widgets/primary_button.dart';
import 'add_services_controller.dart';

class AddServicesView extends GetView<AddServicesController> {
  const AddServicesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<AddServicesController>()) {
      Get.put(AddServicesController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Add Services'),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }
          return Column(
            children: [
              // Custom tabs switcher
              Container(
                color: AppColors.surface,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Row(
                  children: [
                    Expanded(child: _buildTabHeader('Food Menu', 0)),
                    Expanded(child: _buildTabHeader('Laundry Menu', 1)),
                  ],
                ),
              ),
              
              // Menu Body
              Expanded(
                child: Obx(() {
                  if (controller.activeTab.value == 0) {
                    return _buildFoodTab();
                  } else {
                    return _buildLaundryTab();
                  }
                }),
              ),

              // Bottom Cart Bar
              Obx(() {
                if (controller.isCartEmpty) {
                  return const SizedBox.shrink();
                }

                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Cart Total', style: AppTextStyles.bodySmall),
                          Text(
                            '₹${controller.getCartTotal().toInt()}',
                            style: AppTextStyles.titleLarge.copyWith(color: AppColors.primary),
                          ),
                          Text('Will be paid at checkout', style: AppTextStyles.bodySmall),
                        ],
                      ),
                      PrimaryButton(
                        text: 'Place Order',
                        width: 185.w,
                        onPressed: () => controller.placeServicesOrder(),
                      ),
                    ],
                  ),
                );
              }),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTabHeader(String title, int index) {
    return GestureDetector(
      onTap: () => controller.activeTab.value = index,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: controller.activeTab.value == index ? AppColors.primary : Colors.transparent,
              width: 2.r,
            ),
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: AppTextStyles.labelLarge.copyWith(
              color: controller.activeTab.value == index ? AppColors.primary : AppColors.textMuted,
              fontWeight: controller.activeTab.value == index ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFoodTab() {
    return Obx(() {
      // Access cart keys/length to force reactive rebuild when items are added/removed
      final _ = controller.foodCart.length;
      return ListView.builder(
        padding: EdgeInsets.all(20.r),
        itemCount: controller.foodMenu.length,
        itemBuilder: (context, index) {
          final item = controller.foodMenu[index];
          final qty = controller.foodCart[item] ?? 0;

          return Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border, width: 0.5.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NetworkImageWidget(
                  imageUrl: item.imageUrl,
                  width: 75.w,
                  height: 75.h,
                  borderRadius: 8.r,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: AppTextStyles.labelLarge),
                      SizedBox(height: 4.h),
                      Text(
                        item.description,
                        style: AppTextStyles.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        '₹${item.price.toInt()}',
                        style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                _buildQuantitySelector(qty, () => controller.removeFood(item), () => controller.addFood(item)),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildLaundryTab() {
    return Obx(() {
      // Access cart keys/length to force reactive rebuild when items are added/removed
      final _ = controller.laundryCart.length;
      return ListView.builder(
        padding: EdgeInsets.all(20.r),
        itemCount: controller.laundryMenu.length,
        itemBuilder: (context, index) {
          final item = controller.laundryMenu[index];
          final qty = controller.laundryCart[item] ?? 0;

          return Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border, width: 0.5.r),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: const Icon(Icons.local_laundry_service, color: AppColors.accent),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: AppTextStyles.labelLarge),
                      SizedBox(height: 4.h),
                      Text(
                        '${item.category} • ${item.duration}',
                        style: AppTextStyles.bodySmall,
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        '₹${item.price.toInt()}',
                        style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                _buildQuantitySelector(qty, () => controller.removeLaundry(item), () => controller.addLaundry(item)),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildQuantitySelector(int qty, VoidCallback onRemove, VoidCallback onAdd) {
    if (qty == 0) {
      return SizedBox(
        width: 72.w,
        height: 32.h,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6.r),
            ),
            elevation: 0,
          ),
          onPressed: onAdd,
          child: Text(
            'Add',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12.sp,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    return Container(
      width: 72.w,
      height: 32.h,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onRemove,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: const Icon(Icons.remove, size: 12),
            ),
          ),
          Text(
            qty.toString(),
            style: AppTextStyles.labelMedium.copyWith(color: AppColors.textDark, fontSize: 11.sp),
          ),
          GestureDetector(
            onTap: onAdd,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: const Icon(Icons.add, size: 12),
            ),
          ),
        ],
      ),
    );
  }
}
