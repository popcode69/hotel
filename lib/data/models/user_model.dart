import '../../domain/entities/hotel_entities.dart';

class UserModel extends UserEntity {
  const UserModel({
    required String id,
    required String name,
    required String email,
    required String phone,
    required String avatarUrl,
    required String address,
    String? gender,
    String? dob,
    String? city,
    String? state,
    String? country,
    String? pincode,
  }) : super(
          id: id,
          name: name,
          email: email,
          phone: phone,
          avatarUrl: avatarUrl,
          address: address,
          gender: gender,
          dob: dob,
          city: city,
          state: state,
          country: country,
          pincode: pincode,
        );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      avatarUrl: json['profile_image'] ?? json['avatarUrl'] ?? '',
      address: json['address'] ?? '',
      gender: json['gender'],
      dob: json['dob'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      pincode: json['pincode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatarUrl': avatarUrl,
      'profile_image': avatarUrl,
      'address': address,
      'gender': gender,
      'dob': dob,
      'city': city,
      'state': state,
      'country': country,
      'pincode': pincode,
    };
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      avatarUrl: entity.avatarUrl,
      address: entity.address,
      gender: entity.gender,
      dob: entity.dob,
      city: entity.city,
      state: entity.state,
      country: entity.country,
      pincode: entity.pincode,
    );
  }
}
