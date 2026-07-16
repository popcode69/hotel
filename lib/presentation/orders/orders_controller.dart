import 'package:get/get.dart';
import '../../core/base/usecase.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/usecases/get_bookings_usecase.dart';
import '../../domain/repositories/booking_repository.dart';

class OrdersController extends GetxController {
  final GetBookingsUseCase _getBookingsUseCase = Get.find<GetBookingsUseCase>();
  final BookingRepository _bookingRepository = Get.find<BookingRepository>();

  final isLoading = false.obs;
  final bookingsList = <BookingEntity>[].obs;

  // Filtered lists
  final upcomingBookings = <BookingEntity>[].obs;
  final completedBookings = <BookingEntity>[].obs;
  final cancelledBookings = <BookingEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
  }

  void fetchBookings() async {
    isLoading.value = true;
    final res = await _getBookingsUseCase(NoParams());
    isLoading.value = false;

    if (res.isSuccess) {
      bookingsList.assignAll(res.data);
      _partitionBookings();
    }
  }

  void _partitionBookings() {
    upcomingBookings.assignAll(bookingsList.where((b) => b.status.toLowerCase() == 'upcoming'));
    completedBookings.assignAll(bookingsList.where((b) => b.status.toLowerCase() == 'completed'));
    cancelledBookings.assignAll(bookingsList.where((b) => b.status.toLowerCase() == 'cancelled'));
  }

  void cancelBooking(String id) async {
    CustomDialogs.showConfirmation(
      title: 'Cancel Booking',
      description: 'Are you sure you want to cancel this booking? Only 90% of the advance payment is refundable.',
      confirmText: 'Cancel Booking',
      onConfirm: () async {
        isLoading.value = true;
        final res = await _bookingRepository.cancelBooking(id);
        isLoading.value = false;
        
        if (res.isSuccess) {
          fetchBookings();
          CustomDialogs.showSuccess(
            title: 'Booking Cancelled',
            description: 'Your reservation has been cancelled successfully.',
          );
        } else {
          CustomDialogs.showError(
            title: 'Cancellation Failed',
            description: res.failure.message,
          );
        }
      },
    );
  }
}
