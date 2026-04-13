import 'package:json_annotation/json_annotation.dart';

part 'p_owner_booking_model.g.dart';

@JsonSerializable()
class POwnerBookingModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'userId')
  final UserId? userId;
  @JsonKey(name: 'parkingPlaceOwnerId')
  final String? parkingPlaceOwnerId;
  @JsonKey(name: 'parkingPlaceId')
  final ParkingPlaceId? parkingPlaceId;
  @JsonKey(name: 'bookingDate')
  final DateTime? bookingDate;
  @JsonKey(name: 'startTime')
  final DateTime? startTime;
  @JsonKey(name: 'amount')
  final double? amount;
  @JsonKey(name: 'endTime')
  final DateTime? endTime;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'isDeleted')
  final bool? isDeleted;
  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;
  @JsonKey(name: "isUserReviewed")
  final bool? isUserReviewed;
  @JsonKey(name: "isParkingOwnerReviewed")
  final bool? isParkingOwnerReviewed;

  POwnerBookingModel({
    this.id,
    this.userId,
    this.parkingPlaceOwnerId,
    this.parkingPlaceId,
    this.bookingDate,
    this.startTime,
    this.amount,
    this.endTime,
    this.status,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.isUserReviewed,
    this.isParkingOwnerReviewed,
  });

  POwnerBookingModel copyWith({required double ratting}) => POwnerBookingModel(
    id: id,
    userId: userId?.copyWith(ratting: ratting),
    parkingPlaceId: parkingPlaceId,
    parkingPlaceOwnerId: parkingPlaceOwnerId,
    bookingDate: bookingDate,
    startTime: startTime,
    amount: amount,
    endTime: endTime,
    status: status,
    isDeleted: isDeleted,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isUserReviewed: isUserReviewed,
    isParkingOwnerReviewed: isParkingOwnerReviewed,
  );

  factory POwnerBookingModel.fromJson(Map<String, dynamic> json) =>
      _$POwnerBookingModelFromJson(json);

  Map<String, dynamic> toJson() => _$POwnerBookingModelToJson(this);
}

@JsonSerializable()
class ParkingPlaceId {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'locationAddress')
  final String? locationAddress;
  @JsonKey(name: 'chargerType')
  final String? chargerType;

  ParkingPlaceId({this.id, this.name, this.locationAddress, this.chargerType});

  factory ParkingPlaceId.fromJson(Map<String, dynamic> json) =>
      _$ParkingPlaceIdFromJson(json);

  Map<String, dynamic> toJson() => _$ParkingPlaceIdToJson(this);
}

@JsonSerializable()
class UserId {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'profile')
  final String? profile;
  @JsonKey(name: 'fullName')
  final String? fullName;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'role')
  final String? role;
  @JsonKey(name: "rating")
  final double? rating;
  @JsonKey(name: "reviews")
  final int? reviews;

  UserId copyWith({required double ratting}) => UserId(
    id: id,
    profile: profile,
    fullName: fullName,
    email: email,
    role: role,
    rating: ratting,
    reviews: reviews,
  );

  UserId({
    this.id,
    this.profile,
    this.fullName,
    this.email,
    this.role,
    this.rating,
    this.reviews,
  });

  factory UserId.fromJson(Map<String, dynamic> json) => _$UserIdFromJson(json);

  Map<String, dynamic> toJson() => _$UserIdToJson(this);
}
