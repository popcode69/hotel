import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/usecases/get_hotel_details_usecase.dart';
import '../hotel/hotel_list_controller.dart';

class HotelDetailController extends GetxController {
  final GetHotelDetailsUseCase _getHotelDetailsUseCase = Get.find<GetHotelDetailsUseCase>();

  // States
  final isLoading = true.obs;
  final hotel = Rxn<HotelEntity>();
  final selectedRoom = Rxn<RoomEntity>();
  final activeSliderIndex = 0.obs;

  // Rooms and Guests states
  final roomsCount = 1.obs;
  final adultsCount = 2.obs;
  final childrenCount = 0.obs;
  final isTravellingForWork = false.obs;
  final isTravellingWithPets = false.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Prepopulate from search filters if available
    if (Get.isRegistered<HotelListController>()) {
      final listController = Get.find<HotelListController>();
      roomsCount.value = listController.appliedRooms.value;
      adultsCount.value = listController.appliedAdults.value;
      childrenCount.value = listController.appliedChildren.value;
      isTravellingForWork.value = listController.appliedTravellingForWork.value;
      isTravellingWithPets.value = listController.appliedTravellingWithPets.value;
    }
    
    final hotelId = Get.arguments as String?;
    if (hotelId != null) {
      fetchHotelDetails(hotelId);
    } else {
      isLoading.value = false;
      CustomDialogs.showError(
        title: 'Error',
        description: 'No Hotel ID provided.',
      );
    }
  }

  void applyRoomsGuests(int rooms, int adults, int children, bool work, bool pets) {
    roomsCount.value = rooms;
    adultsCount.value = adults;
    childrenCount.value = children;
    isTravellingForWork.value = work;
    isTravellingWithPets.value = pets;
  }

  void fetchHotelDetails(String id) async {
    isLoading.value = true;
    final res = await _getHotelDetailsUseCase(id);
    if (res.isSuccess) {
      hotel.value = res.data;
      // Pre-select the first available room if any
      final avail = res.data.rooms.firstWhereOrNull((r) => r.isAvailable && r.availableRoomsCount > 0);
      if (avail != null) {
        selectedRoom.value = avail;
      }
    } else {
      CustomDialogs.showError(
        title: 'Failed to Load',
        description: res.failure.message,
      );
    }
    isLoading.value = false;
  }

  void selectRoom(RoomEntity room) {
    if (room.isAvailable && room.availableRoomsCount > 0) {
      selectedRoom.value = room;
    } else {
      CustomDialogs.showError(
        title: 'Room Unavailable',
        description: 'This room is currently fully booked. Please select another room.',
      );
    }
  }

  void proceedToBooking() {
    if (hotel.value == null) return;
    if (selectedRoom.value == null) {
      CustomDialogs.showError(
        title: 'Select a Room',
        description: 'Please select a room type from the list to proceed.',
      );
      return;
    }

    Get.toNamed(
      Routes.BOOKING,
      arguments: {
        'hotel': hotel.value!,
        'room': selectedRoom.value!,
      },
    );
  }
}
