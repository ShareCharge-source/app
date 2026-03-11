/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 12:44:08
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:intl/intl.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/features/custom_google_map/model/map_saved_points_model.dart';
import 'package:mygarage/features/ev_owner/booking/cubit/ev_booking_state.dart';

class EvBookingCubit extends SafeCubit<EvBookingState> {
  EvBookingCubit() : super(EvBookingState(selectedDate: DateTime.now()));

  void onBookingDateChanged(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  Future<void> onStartTimeChange(DateTime date) async {
    emit(state.copyWith(startBookingTime: date));
  }

  Future<void> onEndTimeChange(DateTime date) async {
    emit(state.copyWith(endBookingTime: date));
  }

  Future<void> bookNow({Function? onSuccess, required MapSavedPointModel model}) async {
    if (state.startBookingTime == null || state.endBookingTime == null) return;
    emit(state.copyWith(isBookingLoading: true));
    final result = await DioService.instance.request(
      showMessage: true,
      input: RequestInput(
        endpoint: ApiEndPoint.instance.booking,
        method: .POST,
        jsonBody: {
          "parkingPlaceId": model.id,
          "bookingDate": DateFormat('yyyy-MM-dd').format(state.selectedDate),
          "startTime": state.startBookingTime?.toString(),
          "endTime": state.endBookingTime?.toString(),
        },
      ),
      responseBuilder: (data) => data,
    );

    if (result.isSuccess) {
      onSuccess?.call();
    }

    emit(state.copyWith(isBookingLoading: false));
  }
}
