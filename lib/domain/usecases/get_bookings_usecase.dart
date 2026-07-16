import '../../core/base/usecase.dart';
import '../entities/booking_entities.dart';
import '../repositories/booking_repository.dart';

class GetBookingsUseCase implements UseCase<List<BookingEntity>, NoParams> {
  final BookingRepository _repository;

  GetBookingsUseCase(this._repository);

  @override
  Future<Result<List<BookingEntity>>> call(NoParams params) {
    return _repository.getBookings();
  }
}
