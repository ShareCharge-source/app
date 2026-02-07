/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 12:44:08
 * @Email: km.muzahid@gmail.com
 */
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/features/ev_owner/booking/cubit/ev_booking_state.dart';

class EvBookingCubit extends SafeCubit<EvBookingState> {
  EvBookingCubit() : super(EvBookingState(selectedDate: DateTime.now()));

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }
}
