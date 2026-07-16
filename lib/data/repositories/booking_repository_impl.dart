import 'dart:convert';
import '../../core/base/usecase.dart';
import '../../core/errors/failures.dart';
import '../../core/storage/local_storage.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasource/local/dummy_data_source.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final LocalStorage _localStorage;

  BookingRepositoryImpl(this._localStorage);

  @override
  Future<Result<List<BookingEntity>>> getBookings() async {
    await Future.delayed(const Duration(milliseconds: 600));
    try {
      final listJson = _localStorage.getBookingsJson();
      final List<BookingEntity> bookings = [];
      for (var element in listJson) {
        bookings.add(BookingModel.fromJson(jsonDecode(element)));
      }
      // If empty, pre-populate with a completed demo booking to show history
      if (bookings.isEmpty) {
        final demoBooking = BookingModel(
          id: 'bk_demo_101',
          hotel: DummyDataSource.mockHotels[0],
          room: DummyDataSource.mockHotels[0].rooms[0],
          checkInDate: DateTime.now().subtract(const Duration(days: 5)),
          checkOutDate: DateTime.now().subtract(const Duration(days: 3)),
          guestsCount: 2,
          roomsCount: 1,
          adultsCount: 2,
          childrenCount: 0,
          isTravellingForWork: false,
          isTravellingWithPets: false,
          couponCode: null,
          discountAmount: 0.0,
          gstAmount: 720.0,
          serviceChargeAmount: 400.0,
          totalAmount: 10120.0,
          advanceAmount: 1012.0,
          remainingAmount: 9108.0,
          paymentMethod: 'Card',
          status: 'Completed',
          bookingTime: DateTime.now().subtract(const Duration(days: 10)),
        );
        bookings.add(demoBooking);
        await saveBookings(bookings);
      }
      // Sort bookings so newest booking time comes first
      bookings.sort((a, b) => b.bookingTime.compareTo(a.bookingTime));
      return SuccessState(bookings);
    } catch (e) {
      return ErrorState(ServerFailure('Failed to load bookings: $e'));
    }
  }

  @override
  Future<Result<BookingEntity>> createBooking(BookingEntity booking) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    try {
      final getRes = await getBookings();
      List<BookingEntity> currentBookings = [];
      if (getRes.isSuccess) {
        currentBookings = List<BookingEntity>.from(getRes.data);
      }
      
      final model = BookingModel.fromEntity(booking);
      currentBookings.add(model);
      await saveBookings(currentBookings);
      return SuccessState(model);
    } catch (e) {
      return ErrorState(ServerFailure('Failed to confirm booking: $e'));
    }
  }

  @override
  Future<Result<void>> cancelBooking(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    try {
      final getRes = await getBookings();
      if (getRes.isSuccess) {
        final currentBookings = List<BookingEntity>.from(getRes.data);
        final index = currentBookings.indexWhere((b) => b.id == bookingId);
        if (index != -1) {
          final updated = currentBookings[index].copyWith(status: 'Cancelled');
          currentBookings[index] = updated;
          await saveBookings(currentBookings);
          return const SuccessState(null);
        }
      }
      return const ErrorState(ServerFailure('Booking not found.'));
    } catch (e) {
      return ErrorState(ServerFailure('Failed to cancel booking: $e'));
    }
  }

  @override
  Future<Result<List<CouponEntity>>> getCoupons() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return SuccessState(DummyDataSource.mockCoupons);
  }

  @override
  Future<Result<List<FoodItemEntity>>> getFoodMenu() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return SuccessState(DummyDataSource.mockFoodMenu);
  }

  @override
  Future<Result<List<LaundryItemEntity>>> getLaundryMenu() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return SuccessState(DummyDataSource.mockLaundryMenu);
  }

  @override
  Future<Result<BookingEntity>> addServicesToBooking(String bookingId, AddOnOrderEntity addOnOrder) async {
    await Future.delayed(const Duration(milliseconds: 800));
    try {
      final getRes = await getBookings();
      if (getRes.isSuccess) {
        final currentBookings = List<BookingEntity>.from(getRes.data);
        final index = currentBookings.indexWhere((b) => b.id == bookingId);
        if (index != -1) {
          final updated = currentBookings[index].copyWith(addOnOrder: addOnOrder);
          currentBookings[index] = updated;
          await saveBookings(currentBookings);
          return SuccessState(updated);
        }
      }
      return const ErrorState(ServerFailure('Booking not found to add services.'));
    } catch (e) {
      return ErrorState(ServerFailure('Failed to add services: $e'));
    }
  }

  Future<void> saveBookings(List<BookingEntity> bookings) async {
    final List<String> listJson = [];
    for (var element in bookings) {
      listJson.add(jsonEncode(BookingModel.fromEntity(element).toJson()));
    }
    await _localStorage.saveBookingsJson(listJson);
  }
}
