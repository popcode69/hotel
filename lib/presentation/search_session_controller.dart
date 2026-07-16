import 'package:get/get.dart';

class SearchSessionController extends GetxController {
  final destination = ''.obs;
  final checkInDate = DateTime.now().add(const Duration(days: 1)).obs;
  final checkOutDate = DateTime.now().add(const Duration(days: 2)).obs;
  final roomsCount = 1.obs;
  final adultsCount = 2.obs;
  final childrenCount = 0.obs;
  final isTravellingForWork = false.obs;
  final isTravellingWithPets = false.obs;

  void updateSession({
    String? dest,
    DateTime? checkIn,
    DateTime? checkOut,
    int? rooms,
    int? adults,
    int? children,
    bool? work,
    bool? pets,
  }) {
    if (dest != null) destination.value = dest;
    if (checkIn != null) checkInDate.value = checkIn;
    if (checkOut != null) checkOutDate.value = checkOut;
    if (rooms != null) roomsCount.value = rooms;
    if (adults != null) adultsCount.value = adults;
    if (children != null) childrenCount.value = children;
    if (work != null) isTravellingForWork.value = work;
    if (pets != null) isTravellingWithPets.value = pets;
  }
}
