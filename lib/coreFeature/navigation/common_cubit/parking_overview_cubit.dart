/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 14:14:17
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart' show ApiEndPoint;
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/coreFeature/navigation/common_model/parking_overview.dart';

class ParkingOverviewCubit extends SafeCubit<MapEntry<bool, ParkingOverviewModel>> {
  ParkingOverviewCubit()
    : super(
        MapEntry(
          false,
          ParkingOverviewModel(
            allActiveSession: 0,
            allPendingSession: 0,
            totalEarningForthisMonths: 0,
            activeSpaces: 0,
            totalSpaces: 0,
          ),
        ),
      );

  Future<void> getParkingOverview() async {
    if (state.key) return;
    emit(MapEntry(true, state.value.copyWith()));
    final result = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.parkingOverview,
        method: .GET,
        queryParams: {'dateTime': DateTime.now().toString()},
      ),
      responseBuilder: (data) => ParkingOverviewModel.fromJson(data),
    );

    if (result.isSuccess && result.data != null) {
      emit(MapEntry(false, result.data!));
    }
  }
}
