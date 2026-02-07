/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 14:23:06
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';

class EvBookingInfoState extends Equatable {
  final List<DateTime> bookedSlots;
  final DateTime selectedDate;
  const EvBookingInfoState({required this.bookedSlots, required this.selectedDate});

  EvBookingInfoState copyWith({List<DateTime>? bookedSlots, DateTime? selectedDate}) {
    return EvBookingInfoState(
      bookedSlots: bookedSlots ?? this.bookedSlots,
      selectedDate: selectedDate ?? this.selectedDate,
    );
  }

  @override
  List<Object?> get props => [bookedSlots, selectedDate];
}
