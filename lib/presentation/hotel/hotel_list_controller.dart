import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/usecases/get_hotels_usecase.dart';
import '../search_session_controller.dart';

class HotelListController extends GetxController {
  final GetHotelsUseCase _getHotelsUseCase = Get.find<GetHotelsUseCase>();

  // Text Controllers
  final searchController = TextEditingController();

  // States
  final isLoading = false.obs;
  final hotelsList = <HotelEntity>[].obs;

  // Filter States (Temp - applied only on click 'Apply')
  final minPrice = 0.0.obs;
  final maxPrice = 15000.0.obs;
  final ratingFilter = 0.0.obs; // 0 means any
  final distanceFilter = 10.0.obs; // max km
  final tempFacilities = <String>[].obs;
  final tempSortOption = 'Rating'.obs;

  // Active/Applied Filter States
  final appliedMinPrice = 0.0.obs;
  final appliedMaxPrice = 15000.0.obs;
  final appliedRating = 0.0.obs;
  final appliedDistance = 10.0.obs;
  final appliedFacilities = <String>[].obs;
  final appliedSortOption = 'Rating'.obs;

  // Rooms and Guests Temp States
  final tempRooms = 1.obs;
  final tempAdults = 2.obs;
  final tempChildren = 0.obs;
  final tempTravellingForWork = false.obs;
  final tempTravellingWithPets = false.obs;

  // Rooms and Guests Applied States
  final appliedRooms = 1.obs;
  final appliedAdults = 2.obs;
  final appliedChildren = 0.obs;
  final appliedTravellingForWork = false.obs;
  final appliedTravellingWithPets = false.obs;

  final allFilterFacilities = [
    'Swimming Pool',
    'Free WiFi',
    'Fitness Center',
    'Restaurant',
    'Laundry Service',
    'Free Parking',
    'Breakfast Included',
    'Pet Friendly',
    'Air Conditioning',
  ];

  final sortOptions = [
    'Price Low',
    'Price High',
    'Rating',
    'Distance',
    'Newest',
  ];

  @override
  void onInit() {
    super.onInit();
    
    // Check for arguments passed from routing
    final args = Get.arguments;
    if (args is Map<String, dynamic>) {
      if (args.containsKey('search')) {
        searchController.text = args['search'];
      }
      if (args.containsKey('category')) {
        // We can pass category filter directly
      }
      if (args.containsKey('distance')) {
        appliedDistance.value = args['distance'];
        distanceFilter.value = args['distance'];
      }
      if (args.containsKey('sort')) {
        appliedSortOption.value = args['sort'];
        tempSortOption.value = args['sort'];
      }
    }
    
    // Pre-populate filters from SearchSessionController if registered
    if (Get.isRegistered<SearchSessionController>()) {
      final session = Get.find<SearchSessionController>();
      
      appliedRooms.value = session.roomsCount.value;
      appliedAdults.value = session.adultsCount.value;
      appliedChildren.value = session.childrenCount.value;
      appliedTravellingForWork.value = session.isTravellingForWork.value;
      appliedTravellingWithPets.value = session.isTravellingWithPets.value;
      
      tempRooms.value = session.roomsCount.value;
      tempAdults.value = session.adultsCount.value;
      tempChildren.value = session.childrenCount.value;
      tempTravellingForWork.value = session.isTravellingForWork.value;
      tempTravellingWithPets.value = session.isTravellingWithPets.value;

      if (session.destination.value.isNotEmpty) {
        searchController.text = session.destination.value;
      }
    }
    
    fetchHotels();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void fetchHotels() async {
    isLoading.value = true;
    
    final res = await _getHotelsUseCase(GetHotelsParams(
      searchQuery: searchController.text.trim(),
      minPrice: appliedMinPrice.value > 0 ? appliedMinPrice.value : null,
      maxPrice: appliedMaxPrice.value < 15000 ? appliedMaxPrice.value : null,
      minRating: appliedRating.value > 0 ? appliedRating.value : null,
      maxDistance: appliedDistance.value < 10 ? appliedDistance.value : null,
      selectedFacilities: appliedFacilities.isNotEmpty ? appliedFacilities : null,
      sortBy: appliedSortOption.value,
    ));

    if (res.isSuccess) {
      var list = res.data;

      // Filter by pet friendly if selected
      if (appliedTravellingWithPets.value) {
        list = list.where((h) => h.facilities.any((f) => f.name.toLowerCase() == 'pet friendly' || f.name.toLowerCase().contains('pet'))).toList();
      }

      // Filter by rooms capacity.
      // Every hotel has rooms. If the total number of guests (adults + children) divided by number of rooms
      // exceeds any room capacity, we filter it out. Or check if there's any room in the hotel that can fit the average guest count per room.
      final totalGuests = appliedAdults.value + appliedChildren.value;
      final avgGuestsPerRoom = (totalGuests / appliedRooms.value).ceil();
      list = list.where((h) => h.rooms.any((r) => r.capacity >= avgGuestsPerRoom)).toList();

      hotelsList.assignAll(list);
    }
    isLoading.value = false;
  }

  void resetTempFilters() {
    minPrice.value = appliedMinPrice.value;
    maxPrice.value = appliedMaxPrice.value;
    ratingFilter.value = appliedRating.value;
    distanceFilter.value = appliedDistance.value;
    tempFacilities.assignAll(appliedFacilities);
    tempSortOption.value = appliedSortOption.value;
  }

  void toggleFacility(String facility) {
    if (tempFacilities.contains(facility)) {
      tempFacilities.remove(facility);
    } else {
      tempFacilities.add(facility);
    }
  }

  void applyFilters() {
    appliedMinPrice.value = minPrice.value;
    appliedMaxPrice.value = maxPrice.value;
    appliedRating.value = ratingFilter.value;
    appliedDistance.value = distanceFilter.value;
    appliedFacilities.assignAll(tempFacilities);
    appliedSortOption.value = tempSortOption.value;
    
    fetchHotels();
  }

  void applyRoomsGuests() {
    appliedRooms.value = tempRooms.value;
    appliedAdults.value = tempAdults.value;
    appliedChildren.value = tempChildren.value;
    appliedTravellingForWork.value = tempTravellingForWork.value;
    appliedTravellingWithPets.value = tempTravellingWithPets.value;

    if (Get.isRegistered<SearchSessionController>()) {
      final session = Get.find<SearchSessionController>();
      session.updateSession(
        rooms: tempRooms.value,
        adults: tempAdults.value,
        children: tempChildren.value,
        work: tempTravellingForWork.value,
        pets: tempTravellingWithPets.value,
      );
    }

    fetchHotels();
  }

  void clearFilters() {
    minPrice.value = 0.0;
    maxPrice.value = 15000.0;
    ratingFilter.value = 0.0;
    distanceFilter.value = 10.0;
    tempFacilities.clear();
    tempSortOption.value = 'Rating';

    appliedMinPrice.value = 0.0;
    appliedMaxPrice.value = 15000.0;
    appliedRating.value = 0.0;
    appliedDistance.value = 10.0;
    appliedFacilities.clear();
    appliedSortOption.value = 'Rating';

    tempRooms.value = 1;
    tempAdults.value = 2;
    tempChildren.value = 0;
    tempTravellingForWork.value = false;
    tempTravellingWithPets.value = false;

    appliedRooms.value = 1;
    appliedAdults.value = 2;
    appliedChildren.value = 0;
    appliedTravellingForWork.value = false;
    appliedTravellingWithPets.value = false;

    if (Get.isRegistered<SearchSessionController>()) {
      final session = Get.find<SearchSessionController>();
      session.updateSession(
        dest: '',
        rooms: 1,
        adults: 2,
        children: 0,
        work: false,
        pets: false,
      );
    }

    fetchHotels();
  }
}
