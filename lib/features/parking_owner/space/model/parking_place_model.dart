import 'package:json_annotation/json_annotation.dart';

part 'parking_place_model.g.dart';

@JsonSerializable()
class ParkingPlaceModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'userId')
  final String? userId;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'locationAddress')
  final String? locationAddress;
  @JsonKey(name: 'price')
  final int? price;
  @JsonKey(name: 'chargerType')
  final String? chargerType;
  @JsonKey(name: 'isActive')
  final bool? isActive;
  @JsonKey(name: 'images')
  final List<String?>? images;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'latitude')
  final double? latitude;
  @JsonKey(name: 'longitude')
  final double? longitude;
  @JsonKey(name: 'isDeleted')
  final bool? isDeleted;
  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  ParkingPlaceModel({
    this.id,
    this.userId,
    this.name,
    this.locationAddress,
    this.price,
    this.chargerType,
    this.isActive,
    this.images,
    this.status,
    this.latitude,
    this.longitude,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });

  factory ParkingPlaceModel.fromJson(Map<String, dynamic> json) =>
      _$ParkingPlaceModelFromJson(json);
  Map<String, dynamic> toJson() => _$ParkingPlaceModelToJson(this);

  ParkingPlaceModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? locationAddress,
    int? price,
    String? chargerType,
    bool? isActive,
    List<String?>? images,
    String? status,
    double? latitude,
    double? longitude,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ParkingPlaceModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      locationAddress: locationAddress ?? this.locationAddress,
      price: price ?? this.price,
      chargerType: chargerType ?? this.chargerType,
      isActive: isActive ?? this.isActive,
      images: images ?? this.images,
      status: status ?? this.status,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
