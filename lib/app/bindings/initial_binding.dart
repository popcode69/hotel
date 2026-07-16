import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/local_storage.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../data/repositories/hotel_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/get_bookings_usecase.dart';
import '../../domain/usecases/get_hotel_details_usecase.dart';
import '../../domain/usecases/get_hotels_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../presentation/authentication/auth_controller.dart';
import '../../presentation/search_session_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // SharedPreferences injected via async initialisation in main.dart, 
    // so we can resolve and bind it synchronously here.
    final prefs = Get.find<SharedPreferences>();
    final localStorage = LocalStorage(prefs);
    Get.put<LocalStorage>(localStorage, permanent: true);

    // Network Client
    final httpClient = http.Client();
    final apiClient = ApiClient(httpClient);
    if (localStorage.isLoggedIn && localStorage.token.isNotEmpty) {
      apiClient.setAuthToken(localStorage.token);
    }
    Get.put<ApiClient>(apiClient, permanent: true);

    // Repositories
    final authRepo = AuthRepositoryImpl(localStorage, apiClient);
    final hotelRepo = HotelRepositoryImpl();
    final bookingRepo = BookingRepositoryImpl(localStorage);

    Get.put<AuthRepository>(authRepo, permanent: true);
    Get.put<HotelRepository>(hotelRepo, permanent: true);
    Get.put<BookingRepository>(bookingRepo, permanent: true);

    // UseCases
    Get.lazyPut(() => LoginUseCase(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(() => RegisterUseCase(Get.find<AuthRepository>()), fenix: true);
    Get.lazyPut(() => GetHotelsUseCase(Get.find<HotelRepository>()), fenix: true);
    Get.lazyPut(() => GetHotelDetailsUseCase(Get.find<HotelRepository>()), fenix: true);
    Get.lazyPut(() => CreateBookingUseCase(Get.find<BookingRepository>()), fenix: true);
    Get.lazyPut(() => GetBookingsUseCase(Get.find<BookingRepository>()), fenix: true);

    // Bind AuthController permanently so auth/session state remains active globally
    Get.put(AuthController(), permanent: true);
    Get.put(SearchSessionController(), permanent: true);
  }
}
