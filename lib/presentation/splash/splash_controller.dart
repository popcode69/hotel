import 'package:get/get.dart';
import '../../core/storage/local_storage.dart';
import '../../app/routes/app_routes.dart';
import '../search_session_controller.dart';

class SplashController extends GetxController {
  final LocalStorage _localStorage = Get.find<LocalStorage>();

  @override
  void onInit() {
    super.onInit();
    _checkSession();
  }

  void _checkSession() async {
    // Show splash screen logo for 1.5 seconds, then check login status
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!_localStorage.isLoggedIn) {
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  // Search preferences states for bottom sheet
  final destination = ''.obs;
  final checkInDate = DateTime.now().add(const Duration(days: 1)).obs;
  final checkOutDate = DateTime.now().add(const Duration(days: 2)).obs;
  final roomsCount = 1.obs;
  final adultsCount = 2.obs;
  final childrenCount = 0.obs;
  final isTravellingForWork = false.obs;
  final isTravellingWithPets = false.obs;

  void searchHotels() {
    final session = Get.find<SearchSessionController>();
    session.updateSession(
      dest: destination.value,
      checkIn: checkInDate.value,
      checkOut: checkOutDate.value,
      rooms: roomsCount.value,
      adults: adultsCount.value,
      children: childrenCount.value,
      work: isTravellingForWork.value,
      pets: isTravellingWithPets.value,
    );
    // Bypass login for direct search and land on Dashboard
    Get.offAllNamed(Routes.DASHBOARD);
  }
}
