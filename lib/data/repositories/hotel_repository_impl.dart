import '../../core/base/usecase.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../datasource/local/dummy_data_source.dart';

class HotelRepositoryImpl implements HotelRepository {
  
  @override
  Future<Result<List<HotelEntity>>> getHotels({
    String? category,
    String? searchQuery,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    double? maxDistance,
    List<String>? selectedFacilities,
    String? sortBy,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600)); // Simulate network latency

    try {
      var hotels = List<HotelEntity>.from(DummyDataSource.mockHotels);

      // Category filter
      if (category != null && category.isNotEmpty && category != 'All') {
        hotels = hotels.where((h) => h.category.toLowerCase() == category.toLowerCase()).toList();
      }

      // Search Query filter
      if (searchQuery != null && searchQuery.trim().isNotEmpty) {
        final query = searchQuery.trim().toLowerCase();
        hotels = hotels.where((h) =>
            h.name.toLowerCase().contains(query) ||
            h.location.toLowerCase().contains(query)).toList();
      }

      // Price filter
      if (minPrice != null) {
        hotels = hotels.where((h) => h.price >= minPrice).toList();
      }
      if (maxPrice != null) {
        hotels = hotels.where((h) => h.price <= maxPrice).toList();
      }

      // Rating filter
      if (minRating != null) {
        hotels = hotels.where((h) => h.rating >= minRating).toList();
      }

      // Distance filter
      if (maxDistance != null) {
        hotels = hotels.where((h) => h.distance <= maxDistance).toList();
      }

      // Facilities filter
      if (selectedFacilities != null && selectedFacilities.isNotEmpty) {
        hotels = hotels.where((h) {
          final hotelFacNames = h.facilities.map((f) => f.name.toLowerCase()).toList();
          return selectedFacilities.every((selected) => hotelFacNames.contains(selected.toLowerCase()));
        }).toList();
      }

      // Sorting
      if (sortBy != null) {
        switch (sortBy) {
          case 'Price Low':
            hotels.sort((a, b) => a.price.compareTo(b.price));
            break;
          case 'Price High':
            hotels.sort((a, b) => b.price.compareTo(a.price));
            break;
          case 'Rating':
            hotels.sort((a, b) => b.rating.compareTo(a.rating));
            break;
          case 'Distance':
            hotels.sort((a, b) => a.distance.compareTo(b.distance));
            break;
          case 'Newest':
            // Simply sort by ID reversed as a mock for newest
            hotels.sort((a, b) => b.id.compareTo(a.id));
            break;
          default:
            break;
        }
      }

      return SuccessState(hotels);
    } catch (e) {
      return ErrorState(ServerFailure('Failed to fetch hotels: $e'));
    }
  }

  @override
  Future<Result<HotelEntity>> getHotelDetails(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      final hotel = DummyDataSource.mockHotels.firstWhere(
        (h) => h.id == id,
        orElse: () => throw Exception('Hotel not found'),
      );
      return SuccessState(hotel);
    } catch (e) {
      return ErrorState(ServerFailure('Hotel with id $id not found.'));
    }
  }

  @override
  Future<Result<List<String>>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final categories = ['All', 'Luxury', 'Budget', 'Resort', 'Villa', 'Business'];
    return SuccessState(categories);
  }
}
