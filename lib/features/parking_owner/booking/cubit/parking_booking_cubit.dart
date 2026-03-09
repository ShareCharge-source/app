/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/network/dio_service.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:intl/intl.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_state.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/model/p_owner_booking_model.dart';

class ParkingBookingCubit extends SafeCubit<ParkingBookingState> {
  ParkingBookingCubit() : super(const ParkingBookingState());

  void changeTab(ParkingBookingTab tab) {
    emit(state.copyWith(selectedTab: tab, isUpcoming: false));
  }

  void changeDate(DateTime? date) { 
    emit(state.copyWith(date: date));
  }

  void changeUpcoming() {
    emit(state.copyWith(isUpcoming: !state.isUpcoming));
  }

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
          'isPaid': state.selectedTab != ParkingBookingTab.NEW,
          if (state.selectedTab == ParkingBookingTab.NEW) 'status': 'pending',
          if (state.selectedTab == ParkingBookingTab.ACTIVE ||
              state.selectedTab == ParkingBookingTab.HISTORY)
            'status': 'accept',
          if (state.date != null) 'date': DateFormat('yyyy-MM-dd').format(state.date!),
          if (state.selectedTab == ParkingBookingTab.ACTIVE && !state.isUpcoming)
            'booking': 'active',
          if (state.selectedTab == ParkingBookingTab.ACTIVE && state.isUpcoming)
            'booking': 'upcoming',
          'page': page,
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
