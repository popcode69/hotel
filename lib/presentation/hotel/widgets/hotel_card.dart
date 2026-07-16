import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/widgets/network_image_widget.dart';
import '../../../domain/entities/hotel_entities.dart';

class HotelCard extends StatelessWidget {
  final HotelEntity hotel;

  const HotelCard({Key? key, required this.hotel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.HOTEL_DETAIL, arguments: hotel.id),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
          border: Border.all(color: AppColors.border, width: 0.5.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Stack
            Stack(
              children: [
                Hero(
                  tag: 'hotel_img_${hotel.id}',
                  child: NetworkImageWidget(
                    imageUrl: hotel.images[0],
                    height: 180.h,
                    width: double.infinity,
                    borderRadius: 16.r,
                  ),
                ),
                // Rating tag overlay
                Positioned(
                  top: 12.h,
                  right: 12.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded, color: AppColors.secondary, size: 16),
                        SizedBox(width: 4.w),
                        Text(
                          hotel.rating.toString(),
                          style: AppTextStyles.labelMedium.copyWith(color: AppColors.textDark),
                        ),
                      ],
                    ),
                  ),
                ),
                // Category tag overlay
                Positioned(
                  top: 12.h,
                  left: 12.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      hotel.category,
                      style: AppTextStyles.labelSmall.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),

            // Content padding
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          hotel.name,
                          style: AppTextStyles.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '₹${hotel.price.toInt()}',
                        style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: AppColors.textMuted, size: 14),
                          SizedBox(width: 4.w),
                          Text(
                            hotel.location,
                            style: AppTextStyles.bodySmall,
                          ),
                        ],
                      ),
                      Text(
                        '/ night',
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  const Divider(),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.directions_walk, color: AppColors.textMuted, size: 14),
                          SizedBox(width: 4.w),
                          Text(
                            '${hotel.distance} km away',
                            style: AppTextStyles.bodySmall,
                          ),
                          SizedBox(width: 12.w),
                          const Icon(Icons.meeting_room_outlined, color: AppColors.textMuted, size: 14),
                          SizedBox(width: 4.w),
                          Text(
                            '${hotel.availableRooms} rooms left',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: hotel.availableRooms <= 5 ? AppColors.error : AppColors.textMuted,
                              fontWeight: hotel.availableRooms <= 5 ? FontWeight.w600 : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          'Book Now',
                          style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
