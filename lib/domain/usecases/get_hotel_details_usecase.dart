import '../../core/base/usecase.dart';
import '../entities/hotel_entities.dart';
import '../repositories/hotel_repository.dart';

class GetHotelDetailsUseCase implements UseCase<HotelEntity, String> {
  final HotelRepository _repository;

  GetHotelDetailsUseCase(this._repository);

  @override
  Future<Result<HotelEntity>> call(String hotelId) {
    return _repository.getHotelDetails(hotelId);
  }
}
