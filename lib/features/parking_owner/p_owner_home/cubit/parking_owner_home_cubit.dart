import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:intl/intl.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/cubit/parking_owner_home_state.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/model/p_owner_booking_model.dart';

class ParkingOwnerHomeCubit extends SafeCubit<ParkingOwnerHomeState> {
  ParkingOwnerHomeCubit() : super(const ParkingOwnerHomeState(isLoading: false, bookingList: []));

  Future<void> getBookingList({bool isRefresh = false, int page = 1}) async {
    if (state.isLoading) return;
    if (isRefresh) {
      emit(state.copyWith(isLoading: true, bookingList: []));
    }
    final result = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.ownerBookingList,
        method: .GET,
        queryParams: {
          'isPaid': true,
          'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
          'page': page,
          'limit': 10
        },
      ),
      responseBuilder: (data) =>
          List<POwnerBookingModel>.from(data.map((x) => POwnerBookingModel.fromJson(x))),
    );
    emit(
      state.copyWith(isLoading: false, bookingList: [...state.bookingList, ...result.data ?? []]),
    );
  }
}
