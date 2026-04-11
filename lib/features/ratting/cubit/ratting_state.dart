import 'package:equatable/equatable.dart';
import 'package:mygarage/features/ratting/model/review_model.dart';

class RattingState extends Equatable {
  const RattingState({
    this.reviews = const [],
    this.isLoading = false,
    this.isReviewPosting = false,
  });

  final List<ReviewModel> reviews;
  final bool isLoading;
  final bool isReviewPosting;

  RattingState copyWith({
    List<ReviewModel>? reviews,
    bool? isLoading,
    bool? isReviewPosting,
  }) {
    return RattingState(
      reviews: reviews ?? this.reviews,
      isLoading: isLoading ?? this.isLoading,
      isReviewPosting: isReviewPosting ?? this.isReviewPosting,
    );
  }

  @override
  List<Object?> get props => [reviews, isLoading, isReviewPosting];
}
