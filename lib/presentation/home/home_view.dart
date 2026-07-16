import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/network_image_widget.dart';
import '../../app/widgets/shimmer_loading.dart';
import '../hotel/widgets/hotel_card.dart';
import '../hotel/widgets/hotel_mini_card.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => controller.refreshData(),
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello, Welcome 👋',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                        ),
                        Obx(
                          () => Text(
                            controller.userName,
                            style: AppTextStyles.titleLarge,
                          ),
                        ),
                      ],
                    ),
                    Obx(
                      () => CircleAvatar(
                        radius: 24.r,
                        backgroundImage: NetworkImage(controller.userAvatar),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                // Search Bar
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.HOTEL_LIST, arguments: {'search': ''}),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded, color: AppColors.textMuted),
                        SizedBox(width: 12.w),
                        Text(
                          'Search hotels, locations...',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textLight),
                        ),
                        const Spacer(),
                        const Icon(Icons.tune_rounded, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24.h),

                // Offer Banner Slider
                Obx(() => CarouselSlider(
                      options: CarouselOptions(
                        height: 150.h,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        viewportFraction: 0.9,
                        aspectRatio: 2.0,
                        initialPage: 0,
                      ),
                      items: controller.offerBanners.map((banner) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Stack(
                                children: [
                                  NetworkImageWidget(
                                    imageUrl: banner['image']!,
                                    width: double.infinity,
                                    height: double.infinity,
                                    borderRadius: 16.r,
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.r),
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                        colors: [
                                          Colors.black.withOpacity(0.7),
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 16.h,
                                    left: 16.w,
                                    right: 16.w,
                                    child: Text(
                                      banner['title']!,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.sp,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                        );
                      }).toList(),
                    )),
                SizedBox(height: 24.h),

                // Categories removed

                // Nearby Hotels Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Nearby Hotels', style: AppTextStyles.titleMedium),
                    TextButton(
                      onPressed: () => Get.toNamed(Routes.HOTEL_LIST, arguments: {'distance': 2.5}),
                      child: const Text('See All'),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  height: 195.h,
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (_, __) => Padding(
                          padding: EdgeInsets.only(right: 16.w),
                          child: const ShimmerLoading(width: 200, height: 195, borderRadius: 16),
                        ),
                      );
                    }
                    if (controller.nearbyHotels.isEmpty) {
                      return Center(child: Text('No hotels nearby', style: AppTextStyles.bodyMedium));
                    }
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.nearbyHotels.length,
                      itemBuilder: (context, index) {
                        return HotelMiniCard(hotel: controller.nearbyHotels[index]);
                      },
                    );
                  }),
                ),
                SizedBox(height: 24.h),

                // Popular Hotels Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Popular Hotels', style: AppTextStyles.titleMedium),
                    TextButton(
                      onPressed: () => Get.toNamed(Routes.HOTEL_LIST, arguments: {'sort': 'Rating'}),
                      child: const Text('See All'),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  height: 195.h,
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (_, __) => Padding(
                          padding: EdgeInsets.only(right: 16.w),
                          child: const ShimmerLoading(width: 200, height: 195, borderRadius: 16),
                        ),
                      );
                    }
                    if (controller.popularHotels.isEmpty) {
                      return Center(child: Text('No popular hotels', style: AppTextStyles.bodyMedium));
                    }
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.popularHotels.length,
                      itemBuilder: (context, index) {
                        return HotelMiniCard(hotel: controller.popularHotels[index]);
                      },
                    );
                  }),
                ),
                // SizedBox(height: 24.h),

                // Recommended Section commented out
                /*
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Recommended for You', style: AppTextStyles.titleMedium),
                    TextButton(
                      onPressed: () => Get.toNamed(Routes.HOTEL_LIST, arguments: {'category': controller.selectedCategory.value}),
                      child: const Text('See All'),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Obx(() {
                  if (controller.isLoading.value) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      itemBuilder: (_, __) => const ShimmerHotelCard(),
                    );
                  }
                  if (controller.recommendedHotels.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 24.h),
                      child: Center(
                        child: Text(
                          'No hotels found in this category.',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.recommendedHotels.length,
                    itemBuilder: (context, index) {
                      return HotelCard(hotel: controller.recommendedHotels[index]);
                    },
                  );
                }),
                */
              ],
            ),
          ),
        ),
      ),
    );
  }
}
