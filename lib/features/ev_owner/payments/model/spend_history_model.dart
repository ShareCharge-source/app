import 'package:json_annotation/json_annotation.dart';

part 'spend_history_model.g.dart';

@JsonSerializable()
class SpendHistoryModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'totalAmount')
  final int? totalAmount;
  @JsonKey(name: 'bookingParkingPlaceId')
  final BookingParkingPlaceId? bookingParkingPlaceId;
  @JsonKey(name: 'transactionDate')
  final DateTime? transactionDate;

  SpendHistoryModel({this.id, this.totalAmount, this.bookingParkingPlaceId, this.transactionDate});

  factory SpendHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$SpendHistoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$SpendHistoryModelToJson(this);
}

@JsonSerializable()
class BookingParkingPlaceId {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'parkingPlaceId')
  final ParkingPlaceId? parkingPlaceId;

  BookingParkingPlaceId({this.id, this.parkingPlaceId});

  factory BookingParkingPlaceId.fromJson(Map<String, dynamic> json) =>
      _$BookingParkingPlaceIdFromJson(json);
  Map<String, dynamic> toJson() => _$BookingParkingPlaceIdToJson(this);
}

@JsonSerializable()
class ParkingPlaceId {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'locationAddress')
  final String? locationAddress;

  ParkingPlaceId({this.id, this.name, this.locationAddress});

  factory ParkingPlaceId.fromJson(Map<String, dynamic> json) => _$ParkingPlaceIdFromJson(json);
  Map<String, dynamic> toJson() => _$ParkingPlaceIdToJson(this);
}
