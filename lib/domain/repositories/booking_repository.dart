import '../../core/base/usecase.dart';
import '../entities/booking_entities.dart';

abstract class BookingRepository {
  Future<Result<List<BookingEntity>>> getBookings();
  Future<Result<BookingEntity>> createBooking(BookingEntity booking);
  Future<Result<void>> cancelBooking(String bookingId);
  
  Future<Result<List<CouponEntity>>> getCoupons();
  
  Future<Result<List<FoodItemEntity>>> getFoodMenu();
  Future<Result<List<LaundryItemEntity>>> getLaundryMenu();
  Future<Result<BookingEntity>> addServicesToBooking(String bookingId, AddOnOrderEntity addOnOrder);
}
