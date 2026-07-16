import '../../core/base/usecase.dart';
import '../entities/booking_entities.dart';
import '../repositories/booking_repository.dart';

class CreateBookingUseCase implements UseCase<BookingEntity, BookingEntity> {
  final BookingRepository _repository;

  CreateBookingUseCase(this._repository);

  @override
  Future<Result<BookingEntity>> call(BookingEntity booking) {
    return _repository.createBooking(booking);
  }
}
