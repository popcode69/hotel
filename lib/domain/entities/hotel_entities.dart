import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String avatarUrl;
  final String address;
  final String? gender;
  final String? dob;
  final String? city;
  final String? state;
  final String? country;
  final String? pincode;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarUrl,
    required this.address,
    this.gender,
    this.dob,
    this.city,
    this.state,
    this.country,
    this.pincode,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phone,
        avatarUrl,
        address,
        gender,
        dob,
        city,
        state,
        country,
        pincode,
      ];
}

class FacilityEntity extends Equatable {
  final String id;
  final String name;
  final String iconKey; // maps to a material icon name

  const FacilityEntity({
    required this.id,
    required this.name,
    required this.iconKey,
  });

  @override
  List<Object?> get props => [id, name, iconKey];
}

class ReviewEntity extends Equatable {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final String date;

  const ReviewEntity({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
  });

  @override
  List<Object?> get props => [id, userName, userAvatar, rating, comment, date];
}

class RoomEntity extends Equatable {
  final String id;
  final String name;
  final String type;
  final double price;
  final String description;
  final List<String> images;
  final int capacity;
  final bool isAvailable;
  final int availableRoomsCount;
  final List<FacilityEntity> facilities;

  const RoomEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.images,
    required this.capacity,
    required this.isAvailable,
    required this.availableRoomsCount,
    required this.facilities,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        price,
        description,
        images,
        capacity,
        isAvailable,
        availableRoomsCount,
        facilities,
      ];
}

class HotelEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final List<String> images;
  final String location;
  final double rating;
  final int reviewCount;
  final List<ReviewEntity> reviews;
  final double price;
  final double distance;
  final int availableRooms;
  final List<FacilityEntity> facilities;
  final List<RoomEntity> rooms;
  final bool isPopular;
  final bool isRecommended;
  final String category;
  final String phone;

  const HotelEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.images,
    required this.location,
    required this.rating,
    required this.reviewCount,
    required this.reviews,
    required this.price,
    required this.distance,
    required this.availableRooms,
    required this.facilities,
    required this.rooms,
    required this.isPopular,
    required this.isRecommended,
    required this.category,
    required this.phone,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        images,
        location,
        rating,
        reviewCount,
        reviews,
        price,
        distance,
        availableRooms,
        facilities,
        rooms,
        isPopular,
        isRecommended,
        category,
        phone,
      ];
}
