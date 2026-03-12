/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 14:24:01
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/extensions.dart';
import 'package:mygarage/features/ev_owner/booking_info/cubit/ev_booking_info_state.dart';
import 'package:mygarage/features/ev_owner/booking_info/model/user_booking_model.dart';
import 'package:table_calendar/table_calendar.dart';

class EvBookingInfoCubit extends SafeCubit<EvBookingInfoState> {
  EvBookingInfoCubit()
    : super(EvBookingInfoState(bookedSlots: const [], selectedDate: DateTime.now()));
  Future<void> init() async {
    emit(state.copyWith(isAvailableDateLoading: true));
    final result = await DioService.instance.request<List<DateTime>>(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.userByBookingDate,
        method: .GET,
        queryParams: {'date': DateTime.now().toNetworkDate},
      ),
      responseBuilder: (data) {
        return List<String>.from(data).map((e) => DateTime.parse(e)).toList();
      },
    );
    emit(state.copyWith(isAvailableDateLoading: false, bookedSlots: result.data));

    if (state.bookedSlots.isNotEmpty) {
      final index = state.bookedSlots.indexWhere((e) => isSameDay(e, DateTime.now()));
      if (index < 0) return;
      selectDate(state.bookedSlots[index]);
    }
  }

  Future<void> selectDate(DateTime date) async {
    emit(state.copyWith(selectedDate: date, isBookingsLoading: true, bookings: []));
    final result = await DioService.instance.request<List<UserBookingModel>>(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.userBookings,
        method: .GET,
        queryParams: {'date': date.toNetworkDate},
      ),
      responseBuilder: (data) {
        return (data as List).map((e) => UserBookingModel.fromJson(e)).toList();
      },
    );
    emit(state.copyWith(isBookingsLoading: false, bookings: result.data));
  }

  Future<void> payBooking(String bookingId, int index) async {
    if (state.isPaymentLoading) return;
    emit(state.copyWith(isPaymentLoading: true));
    final result = await DioService.instance.request<dynamic>(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.payment,
        method: .POST,
        jsonBody: {'bookingPlakingPlaceId': bookingId},
      ),
      responseBuilder: (data) {
        return data;
      },
    );
    emit(state.copyWith(isPaymentLoading: false));
    if (result.isSuccess && result.data != null) {
      appRouter.push(
        PaymentWebView(
          checkoutUrl: result.data['url'],
          onCancel: () {},
          onSuccess: () {
            final newList = List<UserBookingModel>.from(state.bookings);
            final newModel = newList[index].copyWith(status: 'active', isPaid: true);
            newList[index] = newModel;
            emit(state.copyWith(bookings: newList));
            appRouter.pop();
          },
        ),
      );
    }
  }
}
