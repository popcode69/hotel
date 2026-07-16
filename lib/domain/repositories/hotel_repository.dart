import '../../core/base/usecase.dart';
import '../entities/hotel_entities.dart';

abstract class HotelRepository {
  Future<Result<List<HotelEntity>>> getHotels({
    String? category,
    String? searchQuery,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    double? maxDistance,
    List<String>? selectedFacilities,
    String? sortBy,
  });

  Future<Result<HotelEntity>> getHotelDetails(String id);
  Future<Result<List<String>>> getCategories();
}
