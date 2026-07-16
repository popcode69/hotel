import 'package:equatable/equatable.dart';
import 'hotel_entities.dart';

class CouponEntity extends Equatable {
  final String code;
  final double discountPercentage;
  final double maxDiscountAmount;
  final String description;

  const CouponEntity({
    required this.code,
    required this.discountPercentage,
    required this.maxDiscountAmount,
    required this.description,
  });

  @override
  List<Object?> get props => [code, discountPercentage, maxDiscountAmount, description];
}

class FoodItemEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final String category;
  final bool isAvailable;

  const FoodItemEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [id, name, price, description, imageUrl, category, isAvailable];
}

class LaundryItemEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final String category;
  final String duration;

  const LaundryItemEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.duration,
  });

  @override
  List<Object?> get props => [id, name, price, category, duration];
}

class AddOnOrderEntity extends Equatable {
  final String id;
  final Map<FoodItemEntity, int> foodItems;
  final Map<LaundryItemEntity, int> laundryItems;
  final double totalPrice;
  final String status; // 'Pending', 'In Progress', 'Delivered', 'Cancelled'

  const AddOnOrderEntity({
    required this.id,
    required this.foodItems,
    required this.laundryItems,
    required this.totalPrice,
    required this.status,
  });

  @override
  List<Object?> get props => [id, foodItems, laundryItems, totalPrice, status];
}

class BookingEntity extends Equatable {
  final String id;
  final HotelEntity hotel;
  final RoomEntity room;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final int guestsCount;
  final int roomsCount;
  final int adultsCount;
  final int childrenCount;
  final bool isTravellingForWork;
  final bool isTravellingWithPets;
  final String? couponCode;
  final double discountAmount;
  final double gstAmount;
  final double serviceChargeAmount;
  final double totalAmount;
  final double advanceAmount;
  final double remainingAmount;
  final String paymentMethod; // 'Card', 'UPI', 'NetBanking', 'Wallet'
  final String status; // 'Upcoming', 'Completed', 'Cancelled'
  final AddOnOrderEntity? addOnOrder;
  final DateTime bookingTime;

  const BookingEntity({
    required this.id,
    required this.hotel,
    required this.room,
    required this.checkInDate,
    required this.checkOutDate,
    required this.guestsCount,
    this.roomsCount = 1,
    this.adultsCount = 2,
    this.childrenCount = 0,
    this.isTravellingForWork = false,
    this.isTravellingWithPets = false,
    this.couponCode,
    required this.discountAmount,
    required this.gstAmount,
    required this.serviceChargeAmount,
    required this.totalAmount,
    required this.advanceAmount,
    required this.remainingAmount,
    required this.paymentMethod,
    required this.status,
    this.addOnOrder,
    required this.bookingTime,
  });

  BookingEntity copyWith({
    String? id,
    HotelEntity? hotel,
    RoomEntity? room,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    int? guestsCount,
    int? roomsCount,
    int? adultsCount,
    int? childrenCount,
    bool? isTravellingForWork,
    bool? isTravellingWithPets,
    String? couponCode,
    double? discountAmount,
    double? gstAmount,
    double? serviceChargeAmount,
    double? totalAmount,
    double? advanceAmount,
    double? remainingAmount,
    String? paymentMethod,
    String? status,
    AddOnOrderEntity? addOnOrder,
    DateTime? bookingTime,
  }) {
    return BookingEntity(
      id: id ?? this.id,
      hotel: hotel ?? this.hotel,
      room: room ?? this.room,
      checkInDate: checkInDate ?? this.checkInDate,
      checkOutDate: checkOutDate ?? this.checkOutDate,
      guestsCount: guestsCount ?? this.guestsCount,
      roomsCount: roomsCount ?? this.roomsCount,
      adultsCount: adultsCount ?? this.adultsCount,
      childrenCount: childrenCount ?? this.childrenCount,
      isTravellingForWork: isTravellingForWork ?? this.isTravellingForWork,
      isTravellingWithPets: isTravellingWithPets ?? this.isTravellingWithPets,
      couponCode: couponCode ?? this.couponCode,
      discountAmount: discountAmount ?? this.discountAmount,
      gstAmount: gstAmount ?? this.gstAmount,
      serviceChargeAmount: serviceChargeAmount ?? this.serviceChargeAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      advanceAmount: advanceAmount ?? this.advanceAmount,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      addOnOrder: addOnOrder ?? this.addOnOrder,
      bookingTime: bookingTime ?? this.bookingTime,
    );
  }

  @override
  List<Object?> get props => [
        id,
        hotel,
        room,
        checkInDate,
        checkOutDate,
        guestsCount,
        roomsCount,
        adultsCount,
        childrenCount,
        isTravellingForWork,
        isTravellingWithPets,
        couponCode,
        discountAmount,
        gstAmount,
        serviceChargeAmount,
        totalAmount,
        advanceAmount,
        remainingAmount,
        paymentMethod,
        status,
        addOnOrder,
        bookingTime,
      ];
}
