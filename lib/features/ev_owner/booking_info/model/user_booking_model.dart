import 'package:json_annotation/json_annotation.dart';

part 'user_booking_model.g.dart';

@JsonSerializable()
class UserBookingModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'userId')
  final String? userId;
  @JsonKey(name: 'parkingPlaceOwnerId')
  final ParkingPlaceOwner? parkingPlaceOwner;
  @JsonKey(name: 'parkingPlaceId')
  final ParkingPlaceId? parkingPlace;
  @JsonKey(name: 'bookingDate')
  final DateTime? bookingDate;
  @JsonKey(name: 'startTime')
  final DateTime? startTime;
  @JsonKey(name: 'amount')
  final int? amount;
  @JsonKey(name: 'endTime')
  final DateTime? endTime;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'isPaid')
  final bool? isPaid;
  @JsonKey(name: 'isDeleted')
  final bool? isDeleted;
  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  UserBookingModel({
    this.id,
    this.userId,
    this.parkingPlaceOwner,
    this.parkingPlace,
    this.bookingDate,
    this.startTime,
    this.amount,
    this.endTime,
    this.status,
    this.isPaid,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });

  factory UserBookingModel.fromJson(Map<String, dynamic> json) => _$UserBookingModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserBookingModelToJson(this);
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

  factory ParkingPlaceId.fromJson(Map<String, dynamic> json) => _$ParkingPlaceIdFromJson(json);
  Map<String, dynamic> toJson() => _$ParkingPlaceIdToJson(this);
}

@JsonSerializable()
class ParkingPlaceOwner {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'fullName')
  final String? fullName;

  ParkingPlaceOwner({this.id, this.fullName});

  factory ParkingPlaceOwner.fromJson(Map<String, dynamic> json) =>
      _$ParkingPlaceOwnerFromJson(json);
  Map<String, dynamic> toJson() => _$ParkingPlaceOwnerToJson(this);
}
