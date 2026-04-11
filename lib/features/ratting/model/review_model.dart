import 'package:json_annotation/json_annotation.dart';

part 'review_model.g.dart';

@JsonSerializable()
class ReviewModel {
  final String? review;
  final double rating;
  final String name;
  final String? image;
  final String? date;

  ReviewModel({
    this.review,
    required this.rating,
    required this.name,
    this.date,
    this.image,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
