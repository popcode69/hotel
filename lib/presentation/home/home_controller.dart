import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/usecases/get_hotels_usecase.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../authentication/auth_controller.dart';
import '../search_session_controller.dart';

class HomeController extends GetxController {
  final GetHotelsUseCase _getHotelsUseCase = Get.find<GetHotelsUseCase>();
  final HotelRepository _hotelRepository = Get.find<HotelRepository>();
  final AuthController _authController = Get.find<AuthController>();

  // Text Controllers
  final searchController = TextEditingController();

  // States
  final isLoading = false.obs;
  final categories = <String>[].obs;
  final selectedCategory = 'All'.obs;
  
  final nearbyHotels = <HotelEntity>[].obs;
  final popularHotels = <HotelEntity>[].obs;
  final recommendedHotels = <HotelEntity>[].obs;

  final offerBanners = <Map<String, String>>[
    {
      'title': 'Explore Luxury Stays',
      'image': 'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=600&auto=format&fit=crop'
    },
    {
      'title': 'Find Your Next Escape',
      'image': 'https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=600&auto=format&fit=crop'
    },
    {
      'title': 'Experience Premium Comfort',
      'image': 'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=600&auto=format&fit=crop'
    }
  ].obs;

  String get userName => _authController.currentUser.value?.name ?? 'Guest';
  String get userAvatar => _authController.currentUser.value?.avatarUrl ?? 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&auto=format&fit=crop';

  @override
  void onInit() {
    super.onInit();
    fetchInitialData();
    
    // Listen to changes in SearchSessionController's destination to re-filter
    if (Get.isRegistered<SearchSessionController>()) {
      final session = Get.find<SearchSessionController>();
      ever(session.destination, (_) => fetchHotels());
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void fetchInitialData() async {
    isLoading.value = true;
    
    // Fetch Categories
    final catRes = await _hotelRepository.getCategories();
    if (catRes.isSuccess) {
      categories.assignAll(catRes.data);
    }

    // Fetch Hotels
    await fetchHotels();

    isLoading.value = false;
  }

  Future<void> fetchHotels() async {
    String? searchDest;
    if (Get.isRegistered<SearchSessionController>()) {
      final session = Get.find<SearchSessionController>();
      if (session.destination.value.trim().isNotEmpty) {
        searchDest = session.destination.value.trim().toLowerCase();
      }
    }

    // Nearby Hotels (mock filter: distance <= 2.5km)
    final nearbyRes = await _getHotelsUseCase(GetHotelsParams(
      maxDistance: 2.5,
      searchQuery: searchDest,
    ));
    if (nearbyRes.isSuccess) {
      var list = nearbyRes.data;
      if (searchDest != null) {
        list = list.where((h) =>
            h.name.toLowerCase().contains(searchDest!) ||
            h.location.toLowerCase().contains(searchDest!)).toList();
      }
      nearbyHotels.assignAll(list);
    }

    // Popular Hotels (mock filter: rating >= 4.5, sorted by rating)
    final popularRes = await _getHotelsUseCase(GetHotelsParams(
      minRating: 4.5,
      sortBy: 'Rating',
      searchQuery: searchDest,
    ));
    if (popularRes.isSuccess) {
      var list = popularRes.data;
      if (searchDest != null) {
        list = list.where((h) =>
            h.name.toLowerCase().contains(searchDest!) ||
            h.location.toLowerCase().contains(searchDest!)).toList();
      }
      popularHotels.assignAll(list);
    }

    // Recommended Hotels (all or based on selected category)
    final recRes = await _getHotelsUseCase(GetHotelsParams(
      category: selectedCategory.value,
    ));
    if (recRes.isSuccess) {
      recommendedHotels.assignAll(recRes.data);
    }
  }

  void onCategorySelected(String category) async {
    selectedCategory.value = category;
    isLoading.value = true;
    final recRes = await _getHotelsUseCase(GetHotelsParams(
      category: selectedCategory.value,
    ));
    if (recRes.isSuccess) {
      recommendedHotels.assignAll(recRes.data);
    }
    isLoading.value = false;
  }

  void refreshData() {
    fetchInitialData();
  }
}
