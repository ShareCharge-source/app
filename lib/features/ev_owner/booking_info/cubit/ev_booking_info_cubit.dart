/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 14:24:01
 * @Email: km.muzahid@gmail.com
 */
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/features/ev_owner/booking_info/cubit/ev_booking_info_state.dart';

class EvBookingInfoCubit extends SafeCubit<EvBookingInfoState> {
  EvBookingInfoCubit()
    : super(EvBookingInfoState(bookedSlots: const [], selectedDate: DateTime.now()));
  void init() {
    emit(
      state.copyWith(
        bookedSlots: [
          DateTime.now().subtract(const Duration(days: 2)),
          DateTime.now(),
          DateTime.now().add(const Duration(days: 4)),
          DateTime.now().add(const Duration(days: 8)),
        ],
      ),
    );
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }
}
