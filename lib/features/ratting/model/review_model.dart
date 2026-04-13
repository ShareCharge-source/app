import 'package:json_annotation/json_annotation.dart';

part 'review_model.g.dart';

@JsonSerializable()
class ReviewModel {
  @JsonKey(name: "_id")
  final String? Id;
  @JsonKey(name: "bookingParkingPlaceId")
  final String? bookingParkingPlaceId;
  @JsonKey(name: "parkingPlaceId")
  final String? parkingPlaceId;
  @JsonKey(name: "userId")
  final UserId? userId;
  @JsonKey(name: "rating")
  final double? rating;
  @JsonKey(name: "review")
  final String? review;
  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "createdAt")
  final String? createdAt;
  @JsonKey(name: "updatedAt")
  final String? updatedAt;

  ReviewModel ({
    this.Id,
    this.bookingParkingPlaceId,
    this.parkingPlaceId,
    this.userId,
    this.rating,
    this.review,
    this.type,
    this.createdAt,
    this.updatedAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return _$ReviewModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ReviewModelToJson(this);
  }
}

@JsonSerializable()
class UserId {
  @JsonKey(name: "_id")
  final String? Id;
  @JsonKey(name: "profile")
  final String? profile;
  @JsonKey(name: "fullName")
  final String? fullName;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "role")
  final String? role;

  UserId ({
    this.Id,
    this.profile,
    this.fullName,
    this.email,
    this.role,
  });

  factory UserId.fromJson(Map<String, dynamic> json) {
    return _$UserIdFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$UserIdToJson(this);
  }
}


