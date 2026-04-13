/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:intl/intl.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_state.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/model/p_owner_booking_model.dart';

class ParkingBookingCubit extends SafeCubit<ParkingBookingState> {
  ParkingBookingCubit() : super(const ParkingBookingState());

  CancelToken? cancelToken;

  final Debouncer _debouncer = Debouncer();
  String? searchTerm;

  void changeTab(ParkingBookingTab tab) {
    emit(
      state.copyWith(
        selectedTab: tab,
        isUpcoming: false,
        isLoading: false,
        cleaneDate: true,
      ),
    );
    getBookingList(isRefresh: true);
  }

  void changeDate(DateTime? date) {
    emit(state.copyWith(date: date, cleaneDate: true));
    getBookingList(isRefresh: true);
  }

  void changeUpcoming() {
    emit(
      state.copyWith(
        isUpcoming: !state.isUpcoming,
        isLoading: false,
        cleaneDate: true,
      ),
    );
    getBookingList(isRefresh: true);
  }

  void changeSearchTerm(String searchTerm) {
    this.searchTerm = searchTerm;
    _debouncer.run(() {
      getBookingList(isRefresh: true);
    });
  }

  Future<void> getBookingList({bool isRefresh = false, int page = 1}) async {
    if (isRefresh) {
      cancelToken?.cancel();
      cancelToken = CancelToken();
      emit(state.copyWith(isLoading: true, bookingList: []));
    } else {
      if (state.isLoading) return;
      emit(state.copyWith(isLoading: true));
    }
    final result = await DioService.instance.request(
      input: RequestInput(
        cancelToken: cancelToken,
        endpoint: ApiEndPoint.instance.ownerBookingList,
        method: .GET,
        queryParams: {
          if (searchTerm != null) 'searchTerm': searchTerm,
          'isPaid': state.selectedTab != ParkingBookingTab.NEW,
          if (state.selectedTab == ParkingBookingTab.NEW) 'status': 'pending',
          if (state.selectedTab == ParkingBookingTab.ACTIVE ||
              state.selectedTab == ParkingBookingTab.HISTORY)
            'status': 'accept',
          if (state.selectedTab == ParkingBookingTab.ACTIVE)
            'dateTime': DateTime.now().toString(),
          if (state.date != null)
            'date': DateFormat('yyyy-MM-dd').format(state.date!),
          if (state.selectedTab == ParkingBookingTab.ACTIVE &&
              !state.isUpcoming)
            'booking': 'active',
          if (state.selectedTab == ParkingBookingTab.ACTIVE && state.isUpcoming)
            'booking': 'upcoming',
          'page': page,
          'limit': 10,
        },
      ),
      responseBuilder: (data) => List<POwnerBookingModel>.from(
        data.map((x) => POwnerBookingModel.fromJson(x)),
      ),
    );
    emit(
      state.copyWith(
        isLoading: false,
        bookingList: [...state.bookingList, ...result.data ?? []],
      ),
    );
  }

  Future<void> onRattingComplete({
    required double ratting,
    required int index,
  }) async {
    final list = List<POwnerBookingModel>.from(state.bookingList);
    list[index] = list[index].copyWith(ratting: ratting);
    emit(state.copyWith(bookingList: list));
  }

  Future<void> changeStatus(int index, bool isAccept) async {
    final status = isAccept ? 'accept' : 'cancel';
    final result = await DioService.instance.request(
      input: RequestInput(
        pathParams: [state.bookingList[index].id ?? ''],
        endpoint: ApiEndPoint.instance.bookingAcceptCancel,
        queryParams: {'status': status},
        method: .PATCH,
      ),
      responseBuilder: (data) => data,
    );

    if (result.isSuccess) {
      showSnackBar(
        isAccept
            ? AppString.booking_request_has_been_accepted
            : AppString.booking_request_is_declined,
        type: SnackBarType.success,
      );
      final list = List<POwnerBookingModel>.from(state.bookingList);
      list.removeAt(index);
      emit(state.copyWith(bookingList: list));
    }
  }
}
