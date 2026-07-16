import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/utils/url_launcher_helper.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/repositories/booking_repository.dart';
import 'orders_controller.dart';

class OrderDetailController extends GetxController {
  final BookingRepository _bookingRepository = Get.find<BookingRepository>();

  final isLoading = true.obs;
  final booking = Rxn<BookingEntity>();

  @override
  void onInit() {
    super.onInit();
    final bookingId = Get.arguments as String?;
    if (bookingId != null) {
      loadBookingDetails(bookingId);
    } else {
      isLoading.value = false;
      CustomDialogs.showError(
        title: 'Error',
        description: 'No Booking ID provided.',
      );
      Get.back();
    }
  }

  void loadBookingDetails(String id) async {
    isLoading.value = true;
    final res = await _bookingRepository.getBookings();
    isLoading.value = false;

    if (res.isSuccess) {
      final match = res.data.firstWhereOrNull((b) => b.id == id);
      if (match != null) {
        booking.value = match;
      } else {
        CustomDialogs.showError(title: 'Not Found', description: 'Booking detail could not be loaded.');
        Get.back();
      }
    }
  }

  void navigateToAddServices() {
    if (booking.value == null) return;
    Get.toNamed(
      Routes.ADD_SERVICES,
      arguments: booking.value!.id,
    )?.then((_) {
      // Reload details after returning to see newly added services
      loadBookingDetails(booking.value!.id);
      // Also refresh parent list
      try {
        final parent = Get.find<OrdersController>();
        parent.fetchBookings();
      } catch (_) {}
    });
  }

  void cancelBooking() async {
    if (booking.value == null) return;
    
    CustomDialogs.showConfirmation(
      title: 'Cancel Booking',
      description: 'Are you sure you want to cancel this booking? Only 90% of the advance payment is refundable.',
      confirmText: 'Cancel Booking',
      onConfirm: () async {
        isLoading.value = true;
        final res = await _bookingRepository.cancelBooking(booking.value!.id);
        isLoading.value = false;
        
        if (res.isSuccess) {
          loadBookingDetails(booking.value!.id);
          try {
            final parent = Get.find<OrdersController>();
            parent.fetchBookings();
          } catch (_) {}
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

  void callHotel(String phoneNumber) {
    UrlLauncherHelper.makePhoneCall(phoneNumber);
  }
}
