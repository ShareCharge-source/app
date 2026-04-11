import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/features/ratting/cubit/ratting_state.dart';
import 'package:mygarage/features/ratting/model/review_model.dart';

class RattingCubit extends SafeCubit<RattingState> {
  RattingCubit({required this.parkingId, required this.authCubit})
    : super(const RattingState());

  final String? parkingId;
  final AuthCubit authCubit;

  void getReviews({bool isRefresh = false, int page = 1}) {
    _getReviewsAsync(isRefresh: isRefresh, page: page);
  }

  Future<void> _getReviewsAsync({
    required bool isRefresh,
    required int page,
  }) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, reviews: isRefresh ? [] : null));

    try {
      final response = await DioService.instance.request(
        input: RequestInput(
          endpoint: ApiEndPoint.instance.reviews,
          method: .GET,
          queryParams: {"page": page},
        ),
        responseBuilder: (data) {
          // return List<ReviewModel>.from(data.map((x) => ReviewModel.fromJson(x)));

          return [
            //generate sample data here
            ReviewModel(
              rating: 5,
              name: "John Doe",
              review: "This is a sample review",
              image: Constants.sampleImage,
              date: "2023-01-01",
            ),
            ReviewModel(
              rating: 4,
              name: "John Doe",
              review: "This is a sample review",
              image: Constants.sampleImage,
              date: "2023-01-01",
            ),
          ];
        },
      );

      if (response.isSuccess) {
        emit(
          state.copyWith(
            reviews: isRefresh
                ? [...response.data ?? []]
                : [...state.reviews, ...response.data ?? []],
            isLoading: false,
          ),
        );
      } else {
        emit(state.copyWith(isLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void postReview({required double ratting, required String review}) async {
    emit(state.copyWith(isReviewPosting: true));
    final response = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.reviews,
        jsonBody: {
          if (parkingId != null) "bookingParkingPlaceId": parkingId,
          "rating": ratting,
          "review": review,
          "type": authCubit.state.role == Role.EV_OWNER
              ? "user"
              : "parking-place", //parking-place/user
        },
        method: .POST,
      ),
      responseBuilder: (data) {},
    );

    if (response.isSuccess) {
      getReviews(isRefresh: true);
    } else {
      emit(state.copyWith(isReviewPosting: false));
    }
  }
}
