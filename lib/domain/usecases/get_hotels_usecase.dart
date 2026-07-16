import '../../core/base/usecase.dart';
import '../entities/hotel_entities.dart';
import '../repositories/hotel_repository.dart';

class GetHotelsParams {
  final String? category;
  final String? searchQuery;
  final double? minPrice;
  final double? maxPrice;
  final double? minRating;
  final double? maxDistance;
  final List<String>? selectedFacilities;
  final String? sortBy;

  GetHotelsParams({
    this.category,
    this.searchQuery,
    this.minPrice,
    this.maxPrice,
    this.minRating,
    this.maxDistance,
    this.selectedFacilities,
    this.sortBy,
  });
}

class GetHotelsUseCase implements UseCase<List<HotelEntity>, GetHotelsParams> {
  final HotelRepository _repository;

  GetHotelsUseCase(this._repository);

  @override
  Future<Result<List<HotelEntity>>> call(GetHotelsParams params) {
    return _repository.getHotels(
      category: params.category,
      searchQuery: params.searchQuery,
      minPrice: params.minPrice,
      maxPrice: params.maxPrice,
      minRating: params.minRating,
      maxDistance: params.maxDistance,
      selectedFacilities: params.selectedFacilities,
      sortBy: params.sortBy,
    );
  }
}
