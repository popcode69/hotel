import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/repositories/booking_repository.dart';
import '../hotel/hotel_list_controller.dart';
import '../hotel/hotel_detail_controller.dart';

class BookingController extends GetxController {
  final BookingRepository _bookingRepository = Get.find<BookingRepository>();

  late HotelEntity hotel;
  late RoomEntity room;

  // Form inputs
  final checkInDate = DateTime.now().add(const Duration(days: 1)).obs;
  final checkOutDate = DateTime.now().add(const Duration(days: 2)).obs;
  final guestCount = 2.obs;
  final paymentMethod = 'Card'.obs;

  // Rooms and Guests states
  final roomsCount = 1.obs;
  final adultsCount = 2.obs;
  final childrenCount = 0.obs;
  final isTravellingForWork = false.obs;
  final isTravellingWithPets = false.obs;

  // Add-on food and laundry lists
  final foodMenu = <FoodItemEntity>[].obs;
  final laundryMenu = <LaundryItemEntity>[].obs;

  // Selected add-on carts
  final selectedFoodItems = <FoodItemEntity, int>{}.obs;
  final selectedLaundryItems = <LaundryItemEntity, int>{}.obs;

  // Pricing breakdown
  final nightsCount = 1.obs;
  final basePrice = 0.0.obs;
  final gstAmount = 0.0.obs;
  final serviceChargeAmount = 0.0.obs;
  final addOnTotalPrice = 0.0.obs;
  final totalAmount = 0.0.obs;
  final advanceAmount = 0.0.obs;
  final remainingAmount = 0.0.obs;

  final paymentMethods = ['Card', 'UPI', 'NetBanking', 'Wallet'];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      hotel = args['hotel'] as HotelEntity;
      room = args['room'] as RoomEntity;
      
      // Prepopulate from HotelDetailController or HotelListController
      if (Get.isRegistered<HotelDetailController>()) {
        final detailController = Get.find<HotelDetailController>();
        roomsCount.value = detailController.roomsCount.value;
        adultsCount.value = detailController.adultsCount.value;
        childrenCount.value = detailController.childrenCount.value;
        isTravellingForWork.value = detailController.isTravellingForWork.value;
        isTravellingWithPets.value = detailController.isTravellingWithPets.value;
        guestCount.value = adultsCount.value + childrenCount.value;
      } else if (Get.isRegistered<HotelListController>()) {
        final listController = Get.find<HotelListController>();
        roomsCount.value = listController.appliedRooms.value;
        adultsCount.value = listController.appliedAdults.value;
        childrenCount.value = listController.appliedChildren.value;
        isTravellingForWork.value = listController.appliedTravellingForWork.value;
        isTravellingWithPets.value = listController.appliedTravellingWithPets.value;
        guestCount.value = adultsCount.value + childrenCount.value;
      } else {
        guestCount.value = adultsCount.value + childrenCount.value;
      }
      
      calculatePriceSummary();
      loadMenus();
    } else {
      CustomDialogs.showError(
        title: 'Error',
        description: 'Failed to initialize booking flow.',
      );
      Get.back();
    }
  }

  void loadMenus() async {
    final foodRes = await _bookingRepository.getFoodMenu();
    if (foodRes.isSuccess) {
      foodMenu.assignAll(foodRes.data);
    }
    final laundryRes = await _bookingRepository.getLaundryMenu();
    if (laundryRes.isSuccess) {
      laundryMenu.assignAll(laundryRes.data);
    }
  }

  void selectDateRange(BuildContext context) async {
    final pickedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      initialDateRange: DateTimeRange(start: checkInDate.value, end: checkOutDate.value),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedRange != null) {
      checkInDate.value = pickedRange.start;
      checkOutDate.value = pickedRange.end;
      calculatePriceSummary();
    }
  }

  void applyRoomsGuests(int rooms, int adults, int children, bool work, bool pets) {
    roomsCount.value = rooms;
    adultsCount.value = adults;
    childrenCount.value = children;
    isTravellingForWork.value = work;
    isTravellingWithPets.value = pets;
    guestCount.value = adults + children;

    final totalGuests = adults + children;
    final avgGuestsPerRoom = (totalGuests / rooms).ceil();
    if (avgGuestsPerRoom > room.capacity) {
      Get.snackbar(
        'Capacity Warning',
        'Selected guests per room exceeds the maximum capacity of ${room.capacity} for this room type.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Add-on Mutators
  void addFood(FoodItemEntity item) {
    if (selectedFoodItems.containsKey(item)) {
      selectedFoodItems[item] = selectedFoodItems[item]! + 1;
    } else {
      selectedFoodItems[item] = 1;
    }
    selectedFoodItems.refresh();
    calculatePriceSummary();
  }

  void removeFood(FoodItemEntity item) {
    if (selectedFoodItems.containsKey(item)) {
      if (selectedFoodItems[item] == 1) {
        selectedFoodItems.remove(item);
      } else {
        selectedFoodItems[item] = selectedFoodItems[item]! - 1;
      }
      selectedFoodItems.refresh();
      calculatePriceSummary();
    }
  }

  int getFoodQty(FoodItemEntity item) {
    return selectedFoodItems[item] ?? 0;
  }

  void addLaundry(LaundryItemEntity item) {
    if (selectedLaundryItems.containsKey(item)) {
      selectedLaundryItems[item] = selectedLaundryItems[item]! + 1;
    } else {
      selectedLaundryItems[item] = 1;
    }
    selectedLaundryItems.refresh();
    calculatePriceSummary();
  }

  void removeLaundry(LaundryItemEntity item) {
    if (selectedLaundryItems.containsKey(item)) {
      if (selectedLaundryItems[item] == 1) {
        selectedLaundryItems.remove(item);
      } else {
        selectedLaundryItems[item] = selectedLaundryItems[item]! - 1;
      }
      selectedLaundryItems.refresh();
      calculatePriceSummary();
    }
  }

  int getLaundryQty(LaundryItemEntity item) {
    return selectedLaundryItems[item] ?? 0;
  }

  void clearAddOns() {
    selectedFoodItems.clear();
    selectedLaundryItems.clear();
    calculatePriceSummary();
  }

  void calculatePriceSummary() {
    // Nights
    final diff = checkOutDate.value.difference(checkInDate.value).inDays;
    nightsCount.value = diff <= 0 ? 1 : diff;

    // Base price
    basePrice.value = room.price * nightsCount.value;

    // Taxes & Service Charge
    final taxableAmount = basePrice.value;
    gstAmount.value = taxableAmount * 0.18; // GST 18%
    serviceChargeAmount.value = basePrice.value * 0.05; // Service Charge 5%

    // Calculate Add-on Total Price
    double addonsSum = 0.0;
    selectedFoodItems.forEach((item, qty) {
      addonsSum += item.price * qty;
    });
    selectedLaundryItems.forEach((item, qty) {
      addonsSum += item.price * qty;
    });
    addOnTotalPrice.value = addonsSum;

    // Totals
    final roomTotal = taxableAmount + gstAmount.value + serviceChargeAmount.value;
    advanceAmount.value = roomTotal * 0.10; // 10% of room total paid online
    remainingAmount.value = (roomTotal - advanceAmount.value) + addOnTotalPrice.value; // remaining 90% of room + 100% of add-ons paid at counter
    totalAmount.value = roomTotal + addOnTotalPrice.value;
  }

  void proceedToPayment() {
    AddOnOrderEntity? addOnOrder;
    if (selectedFoodItems.isNotEmpty || selectedLaundryItems.isNotEmpty) {
      addOnOrder = AddOnOrderEntity(
        id: 'ord_${DateTime.now().millisecondsSinceEpoch}',
        foodItems: Map<FoodItemEntity, int>.from(selectedFoodItems),
        laundryItems: Map<LaundryItemEntity, int>.from(selectedLaundryItems),
        totalPrice: addOnTotalPrice.value,
        status: 'Pending',
      );
    }

    // Assemble the Booking entity object
    final finalBooking = BookingEntity(
      id: 'bk_${DateTime.now().millisecondsSinceEpoch}',
      hotel: hotel,
      room: room,
      checkInDate: checkInDate.value,
      checkOutDate: checkOutDate.value,
      guestsCount: guestCount.value,
      roomsCount: roomsCount.value,
      adultsCount: adultsCount.value,
      childrenCount: childrenCount.value,
      isTravellingForWork: isTravellingForWork.value,
      isTravellingWithPets: isTravellingWithPets.value,
      couponCode: null,
      discountAmount: 0.0,
      gstAmount: gstAmount.value,
      serviceChargeAmount: serviceChargeAmount.value,
      totalAmount: totalAmount.value,
      advanceAmount: advanceAmount.value,
      remainingAmount: remainingAmount.value,
      paymentMethod: paymentMethod.value,
      status: 'Upcoming', // Default to Upcoming
      bookingTime: DateTime.now(),
      addOnOrder: addOnOrder,
    );

    // Route to payment page with details
    Get.toNamed(Routes.PAYMENT, arguments: finalBooking);
  }
}
