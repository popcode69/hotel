import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/usecases/create_booking_usecase.dart';

// Payment Gateway Abstraction
abstract class PaymentGateway {
  Future<bool> processPayment(double amount, String method);
}

// Mock implementation of Payment Gateway
class MockPaymentGateway implements PaymentGateway {
  @override
  Future<bool> processPayment(double amount, String method) async {
    // Simulate network processing delay for payment verification
    await Future.delayed(const Duration(seconds: 2));
    return true; // Mock payment always succeeds
  }
}

class PaymentController extends GetxController {
  final CreateBookingUseCase _createBookingUseCase = Get.find<CreateBookingUseCase>();
  
  late BookingEntity bookingDetails;
  final isLoading = false.obs;
  
  // Inject PaymentGateway abstraction. This can be easily replaced by StripePaymentGateway,
  // RazorpayGateway, etc., in bindings without changing the controller or UI.
  final PaymentGateway _paymentGateway = MockPaymentGateway();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as BookingEntity?;
    if (args != null) {
      bookingDetails = args;
    } else {
      CustomDialogs.showError(
        title: 'Error',
        description: 'No booking details found for payment.',
      );
      Get.back();
    }
  }

  void processPayment() async {
    isLoading.value = true;
    
    try {
      // Process payment through abstraction layer
      final success = await _paymentGateway.processPayment(
        bookingDetails.advanceAmount,
        bookingDetails.paymentMethod,
      );

      if (success) {
        // Save the booking to repository/storage
        final res = await _createBookingUseCase(bookingDetails);
        isLoading.value = false;

        if (res.isSuccess) {
          // Navigate to Booking Success Screen with the confirmed booking entity
          Get.offAllNamed(Routes.SUCCESS, arguments: res.data);
        } else {
          CustomDialogs.showError(
            title: 'Booking Error',
            description: res.failure.message,
          );
        }
      } else {
        isLoading.value = false;
        CustomDialogs.showError(
          title: 'Payment Failed',
          description: 'Payment gateway rejected the transaction. Please try again.',
        );
      }
    } catch (e) {
      isLoading.value = false;
      CustomDialogs.showError(
        title: 'Payment Error',
        description: 'An unexpected error occurred during payment processing: $e',
      );
    }
  }
}
