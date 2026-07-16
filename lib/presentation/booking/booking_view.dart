import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/network_image_widget.dart';
import '../../app/widgets/primary_button.dart';
import 'booking_controller.dart';

class BookingView extends GetView<BookingController> {
  const BookingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<BookingController>()) {
      Get.put(BookingController());
    }

    final df = DateFormat('EEE, dd MMM yyyy');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Booking Details'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hotel and Room summary card
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.border, width: 0.5.r),
                ),
                child: Row(
                  children: [
                    NetworkImageWidget(
                      imageUrl: controller.hotel.images[0],
                      width: 90.w,
                      height: 90.h,
                      borderRadius: 8.r,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.hotel.name,
                            style: AppTextStyles.titleSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, color: AppColors.textMuted, size: 12),
                              SizedBox(width: 2.w),
                              Text(
                                controller.hotel.location,
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              controller.room.name,
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Date Picker Selectors
              Text('Check-in / Check-out', style: AppTextStyles.titleSmall),
              SizedBox(height: 8.h),
              GestureDetector(
                onTap: () => controller.selectDateRange(context),
                child: Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, color: AppColors.primary),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Obx(() => Text(df.format(controller.checkInDate.value), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold))),
                                  SizedBox(width: 6.w),
                                  const Icon(Icons.arrow_forward_rounded, size: 12, color: AppColors.textMuted),
                                  SizedBox(width: 6.w),
                                  Obx(() => Text(df.format(controller.checkOutDate.value), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold))),
                                ],
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Obx(() => Text('${controller.nightsCount.value} Nights Stay', style: AppTextStyles.bodySmall)),
                          ],
                        ),
                      ),
                      const Icon(Icons.edit_outlined, color: AppColors.textMuted, size: 18),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Rooms & Guests Picker Row
              Text('Rooms & Guests', style: AppTextStyles.titleSmall),
              SizedBox(height: 8.h),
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
                      const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textMuted),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Room Service Add-ons section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Room Service & Add-ons', style: AppTextStyles.titleSmall),
                  TextButton.icon(
                    onPressed: () => _showAddOnPicker(context),
                    icon: const Icon(Icons.add_circle_outline, size: 16),
                    label: Obx(() => Text(
                      controller.selectedFoodItems.isNotEmpty || controller.selectedLaundryItems.isNotEmpty
                          ? 'Edit Items'
                          : 'Add Services',
                    )),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Obx(() {
                if (controller.selectedFoodItems.isEmpty && controller.selectedLaundryItems.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.border, width: 0.5.r),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.room_service_outlined, color: AppColors.textMuted),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            'Order Food or Laundry services to be ready upon your arrival.',
                            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                
                return Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.border, width: 0.5.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // List food
                      if (controller.selectedFoodItems.isNotEmpty) ...[
                        Text('Food Items:', style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.bold)),
                        SizedBox(height: 6.h),
                        ...controller.selectedFoodItems.entries.map((entry) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 4.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${entry.value}x ${entry.key.name}', style: AppTextStyles.bodyMedium),
                                Text('₹${(entry.key.price * entry.value).toInt()}', style: AppTextStyles.bodyMedium),
                              ],
                            ),
                          );
                        }),
                        SizedBox(height: 10.h),
                      ],
                      // List laundry
                      if (controller.selectedLaundryItems.isNotEmpty) ...[
                        Text('Laundry Services:', style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.bold)),
                        SizedBox(height: 6.h),
                        ...controller.selectedLaundryItems.entries.map((entry) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 4.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${entry.value}x ${entry.key.name}', style: AppTextStyles.bodyMedium),
                                Text('₹${(entry.key.price * entry.value).toInt()}', style: AppTextStyles.bodyMedium),
                              ],
                            ),
                          );
                        }),
                        SizedBox(height: 10.h),
                      ],
                      const Divider(),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Add-ons Subtotal', style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.bold)),
                          Text(
                            '₹${controller.addOnTotalPrice.value.toInt()}',
                            style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              SizedBox(height: 24.h),

              // Price Summary Breakdown
              Text('Price Summary', style: AppTextStyles.titleSmall),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.border, width: 0.5.r),
                ),
                child: Column(
                  children: [
                    _buildPriceRow(
                      'Base Price (${controller.nightsCount.value} Nights)',
                      '₹${controller.basePrice.value.toInt()}',
                    ),
                    SizedBox(height: 10.h),
                    _buildPriceRow('GST (18%)', '₹${controller.gstAmount.value.toInt()}'),
                    SizedBox(height: 10.h),
                    _buildPriceRow('Service Charge (5%)', '₹${controller.serviceChargeAmount.value.toInt()}'),
                    Obx(() {
                      if (controller.addOnTotalPrice.value > 0) {
                        return Padding(
                          padding: EdgeInsets.only(top: 10.h),
                          child: _buildPriceRow(
                            'Room Service Add-ons',
                            '₹${controller.addOnTotalPrice.value.toInt()}',
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    SizedBox(height: 10.h),
                    const Divider(),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Amount', style: AppTextStyles.titleSmall),
                        Obx(() => Text(
                              '₹${controller.totalAmount.value.toInt()}',
                              style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
                            )),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              // Advance Payment Highlights
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Online Advance Payment (10%)',
                          style: AppTextStyles.labelLarge.copyWith(color: AppColors.secondary),
                        ),
                        Obx(() => Text(
                              '₹${controller.advanceAmount.value.toInt()}',
                              style: AppTextStyles.titleMedium.copyWith(color: AppColors.secondary),
                            )),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pay at Hotel Counter (90%)',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
                        ),
                        Obx(() => Text(
                              '₹${controller.remainingAmount.value.toInt()}',
                              style: AppTextStyles.titleSmall.copyWith(color: AppColors.textDark),
                            )),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Payment Method Section
              Text('Payment Method', style: AppTextStyles.titleSmall),
              SizedBox(height: 8.h),
              Obx(
                () => Column(
                  children: controller.paymentMethods.map((method) {
                    return RadioListTile<String>(
                      title: Text(method, style: AppTextStyles.bodyLarge),
                      value: method,
                      groupValue: controller.paymentMethod.value,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        if (val != null) controller.paymentMethod.value = val;
                      },
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 36.h),

              // Bottom Button
              PrimaryButton(
                text: 'Proceed to Pay',
                onPressed: () => controller.proceedToPayment(),
              ),
              SizedBox(height: 48.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted)),
        Text(
          value,
          style: AppTextStyles.bodyLarge.copyWith(
            color: isDiscount ? AppColors.success : AppColors.textDark,
            fontWeight: isDiscount ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  void _showAddOnPicker(BuildContext context) {
    Get.bottomSheet(
      DefaultTabController(
        length: 2,
        child: Container(
          height: 600.h,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
          ),
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Select Room Services', style: AppTextStyles.titleLarge),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
              ),
              // TabBar
              TabBar(
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textMuted,
                indicatorColor: AppColors.primary,
                tabs: const [
                  Tab(text: 'Food & Beverages'),
                  Tab(text: 'Laundry Services'),
                ],
              ),
              // TabBarView
              Expanded(
                child: TabBarView(
                  children: [
                    _buildFoodPickerList(),
                    _buildLaundryPickerList(),
                  ],
                ),
              ),
              // Footer
              Container(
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
                        Text('Add-ons Total', style: AppTextStyles.bodySmall),
                        Obx(() => Text(
                          '₹${controller.addOnTotalPrice.value.toInt()}',
                          style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
                        )),
                      ],
                    ),
                    PrimaryButton(
                      text: 'Confirm Add-ons',
                      width: 180.w,
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildFoodPickerList() {
    return Obx(() {
      if (controller.foodMenu.isEmpty) {
        return const Center(child: CircularProgressIndicator(color: AppColors.primary));
      }
      // Access selectedFoodItems.length to register reactive dependency for the entire list
      final _ = controller.selectedFoodItems.length;
      return ListView.builder(
        padding: EdgeInsets.all(20.r),
        itemCount: controller.foodMenu.length,
        itemBuilder: (context, index) {
          final item = controller.foodMenu[index];
          final qty = controller.selectedFoodItems[item] ?? 0;
          return Container(
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border, width: 0.5.r),
            ),
            child: Row(
              children: [
                NetworkImageWidget(
                  imageUrl: item.imageUrl,
                  width: 60.w,
                  height: 60.h,
                  borderRadius: 8.r,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.bold)),
                      Text('₹${item.price.toInt()}', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
                    ],
                  ),
                ),
                _buildQuantitySelector(
                  qty,
                  () => controller.removeFood(item),
                  () => controller.addFood(item),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildLaundryPickerList() {
    return Obx(() {
      if (controller.laundryMenu.isEmpty) {
        return const Center(child: CircularProgressIndicator(color: AppColors.primary));
      }
      // Access selectedLaundryItems.length to register reactive dependency for the entire list
      final _ = controller.selectedLaundryItems.length;
      return ListView.builder(
        padding: EdgeInsets.all(20.r),
        itemCount: controller.laundryMenu.length,
        itemBuilder: (context, index) {
          final item = controller.laundryMenu[index];
          final qty = controller.selectedLaundryItems[item] ?? 0;
          return Container(
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border, width: 0.5.r),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: const Icon(Icons.local_laundry_service, color: AppColors.accent, size: 20),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.bold)),
                      Text('₹${item.price.toInt()}', style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary)),
                    ],
                  ),
                ),
                _buildQuantitySelector(
                  qty,
                  () => controller.removeLaundry(item),
                  () => controller.addLaundry(item),
                ),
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
