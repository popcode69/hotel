import '../../domain/entities/booking_entities.dart';
import '../../domain/entities/hotel_entities.dart';
import 'hotel_model.dart';

class CouponModel extends CouponEntity {
  const CouponModel({
    required String code,
    required double discountPercentage,
    required double maxDiscountAmount,
    required String description,
  }) : super(
          code: code,
          discountPercentage: discountPercentage,
          maxDiscountAmount: maxDiscountAmount,
          description: description,
        );

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      code: json['code'] ?? '',
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      maxDiscountAmount: (json['maxDiscountAmount'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'discountPercentage': discountPercentage,
      'maxDiscountAmount': maxDiscountAmount,
      'description': description,
    };
  }

  factory CouponModel.fromEntity(CouponEntity entity) {
    return CouponModel(
      code: entity.code,
      discountPercentage: entity.discountPercentage,
      maxDiscountAmount: entity.maxDiscountAmount,
      description: entity.description,
    );
  }
}

class FoodItemModel extends FoodItemEntity {
  const FoodItemModel({
    required String id,
    required String name,
    required double price,
    required String description,
    required String imageUrl,
    required String category,
    required bool isAvailable,
  }) : super(
          id: id,
          name: name,
          price: price,
          description: description,
          imageUrl: imageUrl,
          category: category,
          isAvailable: isAvailable,
        );

  factory FoodItemModel.fromJson(Map<String, dynamic> json) {
    return FoodItemModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      category: json['category'] ?? '',
      isAvailable: json['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
      'category': category,
      'isAvailable': isAvailable,
    };
  }

  factory FoodItemModel.fromEntity(FoodItemEntity entity) {
    return FoodItemModel(
      id: entity.id,
      name: entity.name,
      price: entity.price,
      description: entity.description,
      imageUrl: entity.imageUrl,
      category: entity.category,
      isAvailable: entity.isAvailable,
    );
  }
}

class LaundryItemModel extends LaundryItemEntity {
  const LaundryItemModel({
    required String id,
    required String name,
    required double price,
    required String category,
    required String duration,
  }) : super(
          id: id,
          name: name,
          price: price,
          category: category,
          duration: duration,
        );

  factory LaundryItemModel.fromJson(Map<String, dynamic> json) {
    return LaundryItemModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] ?? '',
      duration: json['duration'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'category': category,
      'duration': duration,
    };
  }

  factory LaundryItemModel.fromEntity(LaundryItemEntity entity) {
    return LaundryItemModel(
      id: entity.id,
      name: entity.name,
      price: entity.price,
      category: entity.category,
      duration: entity.duration,
    );
  }
}

class AddOnOrderModel extends AddOnOrderEntity {
  const AddOnOrderModel({
    required String id,
    required Map<FoodItemEntity, int> foodItems,
    required Map<LaundryItemEntity, int> laundryItems,
    required double totalPrice,
    required String status,
  }) : super(
          id: id,
          foodItems: foodItems,
          laundryItems: laundryItems,
          totalPrice: totalPrice,
          status: status,
        );

  factory AddOnOrderModel.fromJson(Map<String, dynamic> json) {
    final foodMap = <FoodItemEntity, int>{};
    if (json['foodItems'] != null) {
      for (var element in (json['foodItems'] as List)) {
        final item = FoodItemModel.fromJson(element['item']);
        final qty = element['quantity'] as int;
        foodMap[item] = qty;
      }
    }

    final laundryMap = <LaundryItemEntity, int>{};
    if (json['laundryItems'] != null) {
      for (var element in (json['laundryItems'] as List)) {
        final item = LaundryItemModel.fromJson(element['item']);
        final qty = element['quantity'] as int;
        laundryMap[item] = qty;
      }
    }

    return AddOnOrderModel(
      id: json['id'] ?? '',
      foodItems: foodMap,
      laundryItems: laundryMap,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'Pending',
    );
  }

  Map<String, dynamic> toJson() {
    final foodList = foodItems.entries.map((e) => {
      'item': FoodItemModel.fromEntity(e.key).toJson(),
      'quantity': e.value,
    }).toList();

    final laundryList = laundryItems.entries.map((e) => {
      'item': LaundryItemModel.fromEntity(e.key).toJson(),
      'quantity': e.value,
    }).toList();

    return {
      'id': id,
      'foodItems': foodList,
      'laundryItems': laundryList,
      'totalPrice': totalPrice,
      'status': status,
    };
  }

  factory AddOnOrderModel.fromEntity(AddOnOrderEntity entity) {
    return AddOnOrderModel(
      id: entity.id,
      foodItems: entity.foodItems,
      laundryItems: entity.laundryItems,
      totalPrice: entity.totalPrice,
      status: entity.status,
    );
  }
}

class BookingModel extends BookingEntity {
  const BookingModel({
    required String id,
    required HotelEntity hotel,
    required RoomEntity room,
    required DateTime checkInDate,
    required DateTime checkOutDate,
    required int guestsCount,
    int roomsCount = 1,
    int adultsCount = 2,
    int childrenCount = 0,
    bool isTravellingForWork = false,
    bool isTravellingWithPets = false,
    String? couponCode,
    required double discountAmount,
    required double gstAmount,
    required double serviceChargeAmount,
    required double totalAmount,
    required double advanceAmount,
    required double remainingAmount,
    required String paymentMethod,
    required String status,
    AddOnOrderEntity? addOnOrder,
    required DateTime bookingTime,
  }) : super(
          id: id,
          hotel: hotel,
          room: room,
          checkInDate: checkInDate,
          checkOutDate: checkOutDate,
          guestsCount: guestsCount,
          roomsCount: roomsCount,
          adultsCount: adultsCount,
          childrenCount: childrenCount,
          isTravellingForWork: isTravellingForWork,
          isTravellingWithPets: isTravellingWithPets,
          couponCode: couponCode,
          discountAmount: discountAmount,
          gstAmount: gstAmount,
          serviceChargeAmount: serviceChargeAmount,
          totalAmount: totalAmount,
          advanceAmount: advanceAmount,
          remainingAmount: remainingAmount,
          paymentMethod: paymentMethod,
          status: status,
          addOnOrder: addOnOrder,
          bookingTime: bookingTime,
        );

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? '',
      hotel: HotelModel.fromJson(json['hotel']),
      room: RoomModel.fromJson(json['room']),
      checkInDate: DateTime.parse(json['checkInDate']),
      checkOutDate: DateTime.parse(json['checkOutDate']),
      guestsCount: json['guestsCount'] ?? 1,
      roomsCount: json['roomsCount'] ?? 1,
      adultsCount: json['adultsCount'] ?? 2,
      childrenCount: json['childrenCount'] ?? 0,
      isTravellingForWork: json['isTravellingForWork'] ?? false,
      isTravellingWithPets: json['isTravellingWithPets'] ?? false,
      couponCode: json['couponCode'],
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0.0,
      gstAmount: (json['gstAmount'] as num?)?.toDouble() ?? 0.0,
      serviceChargeAmount: (json['serviceChargeAmount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      advanceAmount: (json['advanceAmount'] as num?)?.toDouble() ?? 0.0,
      remainingAmount: (json['remainingAmount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: json['paymentMethod'] ?? 'Card',
      status: json['status'] ?? 'Upcoming',
      addOnOrder: json['addOnOrder'] != null ? AddOnOrderModel.fromJson(json['addOnOrder']) : null,
      bookingTime: DateTime.parse(json['bookingTime'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hotel': HotelModel.fromEntity(hotel).toJson(),
      'room': RoomModel.fromEntity(room).toJson(),
      'checkInDate': checkInDate.toIso8601String(),
      'checkOutDate': checkOutDate.toIso8601String(),
      'guestsCount': guestsCount,
      'roomsCount': roomsCount,
      'adultsCount': adultsCount,
      'childrenCount': childrenCount,
      'isTravellingForWork': isTravellingForWork,
      'isTravellingWithPets': isTravellingWithPets,
      'couponCode': couponCode,
      'discountAmount': discountAmount,
      'gstAmount': gstAmount,
      'serviceChargeAmount': serviceChargeAmount,
      'totalAmount': totalAmount,
      'advanceAmount': advanceAmount,
      'remainingAmount': remainingAmount,
      'paymentMethod': paymentMethod,
      'status': status,
      'addOnOrder': addOnOrder != null ? AddOnOrderModel.fromEntity(addOnOrder!).toJson() : null,
      'bookingTime': bookingTime.toIso8601String(),
    };
  }

  factory BookingModel.fromEntity(BookingEntity entity) {
    return BookingModel(
      id: entity.id,
      hotel: entity.hotel,
      room: entity.room,
      checkInDate: entity.checkInDate,
      checkOutDate: entity.checkOutDate,
      guestsCount: entity.guestsCount,
      roomsCount: entity.roomsCount,
      adultsCount: entity.adultsCount,
      childrenCount: entity.childrenCount,
      isTravellingForWork: entity.isTravellingForWork,
      isTravellingWithPets: entity.isTravellingWithPets,
      couponCode: entity.couponCode,
      discountAmount: entity.discountAmount,
      gstAmount: entity.gstAmount,
      serviceChargeAmount: entity.serviceChargeAmount,
      totalAmount: entity.totalAmount,
      advanceAmount: entity.advanceAmount,
      remainingAmount: entity.remainingAmount,
      paymentMethod: entity.paymentMethod,
      status: entity.status,
      addOnOrder: entity.addOnOrder,
      bookingTime: entity.bookingTime,
    );
  }
}
