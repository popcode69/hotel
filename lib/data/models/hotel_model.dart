import '../../domain/entities/hotel_entities.dart';

class FacilityModel extends FacilityEntity {
  const FacilityModel({
    required String id,
    required String name,
    required String iconKey,
  }) : super(id: id, name: name, iconKey: iconKey);

  factory FacilityModel.fromJson(Map<String, dynamic> json) {
    return FacilityModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      iconKey: json['iconKey'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iconKey': iconKey,
    };
  }

  static List<FacilityModel> fromJsonList(List<dynamic> list) {
    return list.map((item) => FacilityModel.fromJson(item)).toList();
  }

  static List<Map<String, dynamic>> toJsonList(List<FacilityEntity> list) {
    return list.map((item) => FacilityModel.fromEntity(item).toJson()).toList();
  }

  factory FacilityModel.fromEntity(FacilityEntity entity) {
    return FacilityModel(
      id: entity.id,
      name: entity.name,
      iconKey: entity.iconKey,
    );
  }
}

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required String id,
    required String userName,
    required String userAvatar,
    required double rating,
    required String comment,
    required String date,
  }) : super(
          id: id,
          userName: userName,
          userAvatar: userAvatar,
          rating: rating,
          comment: comment,
          date: date,
        );

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? '',
      userName: json['userName'] ?? '',
      userAvatar: json['userAvatar'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      comment: json['comment'] ?? '',
      date: json['date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'userAvatar': userAvatar,
      'rating': rating,
      'comment': comment,
      'date': date,
    };
  }

  static List<ReviewModel> fromJsonList(List<dynamic> list) {
    return list.map((item) => ReviewModel.fromJson(item)).toList();
  }

  static List<Map<String, dynamic>> toJsonList(List<ReviewEntity> list) {
    return list.map((item) => ReviewModel.fromEntity(item).toJson()).toList();
  }

  factory ReviewModel.fromEntity(ReviewEntity entity) {
    return ReviewModel(
      id: entity.id,
      userName: entity.userName,
      userAvatar: entity.userAvatar,
      rating: entity.rating,
      comment: entity.comment,
      date: entity.date,
    );
  }
}

class RoomModel extends RoomEntity {
  const RoomModel({
    required String id,
    required String name,
    required String type,
    required double price,
    required String description,
    required List<String> images,
    required int capacity,
    required bool isAvailable,
    required int availableRoomsCount,
    required List<FacilityEntity> facilities,
  }) : super(
          id: id,
          name: name,
          type: type,
          price: price,
          description: description,
          images: images,
          capacity: capacity,
          isAvailable: isAvailable,
          availableRoomsCount: availableRoomsCount,
          facilities: facilities,
        );

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      capacity: json['capacity'] ?? 2,
      isAvailable: json['isAvailable'] ?? true,
      availableRoomsCount: json['availableRoomsCount'] ?? 1,
      facilities: json['facilities'] != null
          ? FacilityModel.fromJsonList(json['facilities'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'price': price,
      'description': description,
      'images': images,
      'capacity': capacity,
      'isAvailable': isAvailable,
      'availableRoomsCount': availableRoomsCount,
      'facilities': FacilityModel.toJsonList(facilities),
    };
  }

  static List<RoomModel> fromJsonList(List<dynamic> list) {
    return list.map((item) => RoomModel.fromJson(item)).toList();
  }

  static List<Map<String, dynamic>> toJsonList(List<RoomEntity> list) {
    return list.map((item) => RoomModel.fromEntity(item).toJson()).toList();
  }

  factory RoomModel.fromEntity(RoomEntity entity) {
    return RoomModel(
      id: entity.id,
      name: entity.name,
      type: entity.type,
      price: entity.price,
      description: entity.description,
      images: entity.images,
      capacity: entity.capacity,
      isAvailable: entity.isAvailable,
      availableRoomsCount: entity.availableRoomsCount,
      facilities: entity.facilities,
    );
  }
}

class HotelModel extends HotelEntity {
  const HotelModel({
    required String id,
    required String name,
    required String description,
    required List<String> images,
    required String location,
    required double rating,
    required int reviewCount,
    required List<ReviewEntity> reviews,
    required double price,
    required double distance,
    required int availableRooms,
    required List<FacilityEntity> facilities,
    required List<RoomEntity> rooms,
    required bool isPopular,
    required bool isRecommended,
    required String category,
    required String phone,
  }) : super(
          id: id,
          name: name,
          description: description,
          images: images,
          location: location,
          rating: rating,
          reviewCount: reviewCount,
          reviews: reviews,
          price: price,
          distance: distance,
          availableRooms: availableRooms,
          facilities: facilities,
          rooms: rooms,
          isPopular: isPopular,
          isRecommended: isRecommended,
          category: category,
          phone: phone,
        );

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    return HotelModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      location: json['location'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
      reviews: json['reviews'] != null
          ? ReviewModel.fromJsonList(json['reviews'])
          : [],
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      availableRooms: json['availableRooms'] ?? 0,
      facilities: json['facilities'] != null
          ? FacilityModel.fromJsonList(json['facilities'])
          : [],
      rooms: json['rooms'] != null
          ? RoomModel.fromJsonList(json['rooms'])
          : [],
      isPopular: json['isPopular'] ?? false,
      isRecommended: json['isRecommended'] ?? false,
      category: json['category'] ?? '',
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'images': images,
      'location': location,
      'rating': rating,
      'reviewCount': reviewCount,
      'reviews': ReviewModel.toJsonList(reviews),
      'price': price,
      'distance': distance,
      'availableRooms': availableRooms,
      'facilities': FacilityModel.toJsonList(facilities),
      'rooms': RoomModel.toJsonList(rooms),
      'isPopular': isPopular,
      'isRecommended': isRecommended,
      'category': category,
      'phone': phone,
    };
  }

  static List<HotelModel> fromJsonList(List<dynamic> list) {
    return list.map((item) => HotelModel.fromJson(item)).toList();
  }

  static List<Map<String, dynamic>> toJsonList(List<HotelEntity> list) {
    return list.map((item) => HotelModel.fromEntity(item).toJson()).toList();
  }

  factory HotelModel.fromEntity(HotelEntity entity) {
    return HotelModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      images: entity.images,
      location: entity.location,
      rating: entity.rating,
      reviewCount: entity.reviewCount,
      reviews: entity.reviews,
      price: entity.price,
      distance: entity.distance,
      availableRooms: entity.availableRooms,
      facilities: entity.facilities,
      rooms: entity.rooms,
      isPopular: entity.isPopular,
      isRecommended: entity.isRecommended,
      category: entity.category,
      phone: entity.phone,
    );
  }
}
