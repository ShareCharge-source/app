import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel {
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
  @JsonKey(name: 'isActive')
  final bool? isActive;
  @JsonKey(name: 'isDeleted')
  final bool? isDeleted;
  @JsonKey(name: 'isVerified')
  final bool? isVerified;
  @JsonKey(name: 'isStripeConnectedAccount')
  final bool? isStripeConnectedAccount;
  @JsonKey(name: 'adminComission')
  final int? adminComission;
  @JsonKey(name: 'createdAt')
  final String? createdAt;
  @JsonKey(name: 'updatedAt')
  final String? updatedAt;
  @JsonKey(name: '__v')
  final int? v;
  @JsonKey(name: 'stripeConnectedDashboardUrl')
  final String? stripeConnectedDashboardUrl;
  @JsonKey(name: 'charger_speed')
  final String? chargerSpeed;
  @JsonKey(name: 'charger_type')
  final String? chargerType;
  @JsonKey(name: 'ev_brand')
  final String? evBrand;
  @JsonKey(name: 'phone')
  final String? phone;
  @JsonKey(name: 'totalBooking')
  final int? totalBooking;
  @JsonKey(name: 'totalParkingSpace')
  final int? totalParkingSpace;

  ProfileModel({
    this.id,
    this.profile,
    this.fullName,
    this.email,
    this.role,
    this.isActive,
    this.isDeleted,
    this.isVerified,
    this.isStripeConnectedAccount,
    this.adminComission,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.stripeConnectedDashboardUrl,
    this.chargerSpeed,
    this.chargerType,
    this.evBrand,
    this.phone,
    this.totalBooking,
    this.totalParkingSpace,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}