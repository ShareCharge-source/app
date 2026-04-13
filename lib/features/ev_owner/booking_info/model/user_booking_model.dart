import 'package:json_annotation/json_annotation.dart';

part 'user_booking_model.g.dart';

@JsonSerializable()
class UserBookingModel {
  @JsonKey(name: "_id")
  final String? Id;
  @JsonKey(name: "userId")
  final String? userId;
  @JsonKey(name: "parkingPlaceOwnerId")
  final ParkingPlaceOwnerId? parkingPlaceOwnerId;
  @JsonKey(name: "parkingPlaceId")
  final ParkingPlaceId? parkingPlaceId;
  @JsonKey(name: "bookingDate")
  final String? bookingDate;
  @JsonKey(name: "startTime")
  final String? startTime;
  @JsonKey(name: "amount")
  final double? amount;
  @JsonKey(name: "endTime")
  final String? endTime;
  @JsonKey(name: "parkingPlaceName")
  final String? parkingPlaceName;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "isPaid")
  final bool? isPaid;
  @JsonKey(name: "isDeleted")
  final bool? isDeleted;
  @JsonKey(name: "isUserReviewed")
  final bool? isUserReviewed;
  @JsonKey(name: "isParkingOwnerReviewed")
  final bool? isParkingOwnerReviewed;
  @JsonKey(name: "createdAt")
  final String? createdAt;
  @JsonKey(name: "updatedAt")
  final String? updatedAt;

  UserBookingModel({
    this.Id,
    this.userId,
    this.parkingPlaceOwnerId,
    this.parkingPlaceId,
    this.bookingDate,
    this.startTime,
    this.amount,
    this.endTime,
    this.parkingPlaceName,
    this.status,
    this.isPaid,
    this.isDeleted,
    this.isUserReviewed,
    this.isParkingOwnerReviewed,
    this.createdAt,
    this.updatedAt,
  });

  UserBookingModel copyWith({bool? isPaid, String? status}) => UserBookingModel(
    Id: Id,
    userId: userId,
    parkingPlaceOwnerId: parkingPlaceOwnerId,
    parkingPlaceId: parkingPlaceId,
    bookingDate: bookingDate,
    startTime: startTime,
    amount: amount,
    endTime: endTime,
    parkingPlaceName: parkingPlaceName,
    status: status ?? this.status,
    isPaid: isPaid ?? this.isPaid,
    isDeleted: isDeleted,
    isUserReviewed: isUserReviewed,
    isParkingOwnerReviewed: isParkingOwnerReviewed,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  factory UserBookingModel.fromJson(Map<String, dynamic> json) {
    return _$UserBookingModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$UserBookingModelToJson(this);
  }
}

@JsonSerializable()
class ParkingPlaceOwnerId {
  @JsonKey(name: "_id")
  final String? Id;
  @JsonKey(name: "fullName")
  final String? fullName;

  ParkingPlaceOwnerId({this.Id, this.fullName});

  factory ParkingPlaceOwnerId.fromJson(Map<String, dynamic> json) {
    return _$ParkingPlaceOwnerIdFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ParkingPlaceOwnerIdToJson(this);
  }
}

@JsonSerializable()
class ParkingPlaceId {
  @JsonKey(name: "rating")
  final double? rating;
  @JsonKey(name: "reviews")
  final int? reviews;
  @JsonKey(name: "_id")
  final String? Id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "locationAddress")
  final String? locationAddress;
  @JsonKey(name: "chargerType")
  final String? chargerType;

  ParkingPlaceId({
    this.rating,
    this.reviews,
    this.Id,
    this.name,
    this.locationAddress,
    this.chargerType,
  });

  factory ParkingPlaceId.fromJson(Map<String, dynamic> json) {
    return _$ParkingPlaceIdFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ParkingPlaceIdToJson(this);
  }
}
