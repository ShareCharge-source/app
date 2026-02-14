/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_state.dart';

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
}
