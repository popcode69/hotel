import 'package:get/get.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/repositories/booking_repository.dart';

class AddServicesController extends GetxController {
  final BookingRepository _bookingRepository = Get.find<BookingRepository>();

  late String bookingId;

  // States
  final isLoading = true.obs;
  final activeTab = 0.obs; // 0: Food, 1: Laundry

  final foodMenu = <FoodItemEntity>[].obs;
  final laundryMenu = <LaundryItemEntity>[].obs;

  // Carts
  final foodCart = <FoodItemEntity, int>{}.obs;
  final laundryCart = <LaundryItemEntity, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    final id = Get.arguments as String?;
    if (id != null) {
      bookingId = id;
      loadMenus();
    } else {
      isLoading.value = false;
      CustomDialogs.showError(
        title: 'Error',
        description: 'No booking reference for add-ons.',
      );
      Get.back();
    }
  }

  void loadMenus() async {
    isLoading.value = true;
    
    // Food
    final foodRes = await _bookingRepository.getFoodMenu();
    if (foodRes.isSuccess) {
      foodMenu.assignAll(foodRes.data);
    }

    // Laundry
    final laundryRes = await _bookingRepository.getLaundryMenu();
    if (laundryRes.isSuccess) {
      laundryMenu.assignAll(laundryRes.data);
    }

    isLoading.value = false;
  }

  void addFood(FoodItemEntity item) {
    if (foodCart.containsKey(item)) {
      foodCart[item] = foodCart[item]! + 1;
    } else {
      foodCart[item] = 1;
    }
    foodCart.refresh();
  }

  void removeFood(FoodItemEntity item) {
    if (foodCart.containsKey(item)) {
      if (foodCart[item] == 1) {
        foodCart.remove(item);
      } else {
        foodCart[item] = foodCart[item]! - 1;
      }
      foodCart.refresh();
    }
  }

  int getFoodQty(FoodItemEntity item) {
    return foodCart[item] ?? 0;
  }

  void addLaundry(LaundryItemEntity item) {
    if (laundryCart.containsKey(item)) {
      laundryCart[item] = laundryCart[item]! + 1;
    } else {
      laundryCart[item] = 1;
    }
    laundryCart.refresh();
  }

  void removeLaundry(LaundryItemEntity item) {
    if (laundryCart.containsKey(item)) {
      if (laundryCart[item] == 1) {
        laundryCart.remove(item);
      } else {
        laundryCart[item] = laundryCart[item]! - 1;
      }
      laundryCart.refresh();
    }
  }

  int getLaundryQty(LaundryItemEntity item) {
    return laundryCart[item] ?? 0;
  }

  double getCartTotal() {
    double total = 0.0;
    foodCart.forEach((item, qty) {
      total += item.price * qty;
    });
    laundryCart.forEach((item, qty) {
      total += item.price * qty;
    });
    return total;
  }

  bool get isCartEmpty => foodCart.isEmpty && laundryCart.isEmpty;

  void placeServicesOrder() async {
    if (isCartEmpty) return;

    isLoading.value = true;
    
    final addOnOrder = AddOnOrderEntity(
      id: 'ord_${DateTime.now().millisecondsSinceEpoch}',
      foodItems: Map<FoodItemEntity, int>.from(foodCart),
      laundryItems: Map<LaundryItemEntity, int>.from(laundryCart),
      totalPrice: getCartTotal(),
      status: 'In Progress',
    );

    final res = await _bookingRepository.addServicesToBooking(bookingId, addOnOrder);
    isLoading.value = false;

    if (res.isSuccess) {
      CustomDialogs.showSuccess(
        title: 'Order Placed!',
        description: 'Your add-on room services have been successfully requested. Charges of ₹${addOnOrder.totalPrice.toInt()} will be added to your counter bill.',
        buttonText: 'Done',
        onPressed: () {
          foodCart.clear();
          laundryCart.clear();
          Get.back();
        },
      );
    } else {
      CustomDialogs.showError(
        title: 'Order Failed',
        description: res.failure.message,
      );
    }
  }
}
