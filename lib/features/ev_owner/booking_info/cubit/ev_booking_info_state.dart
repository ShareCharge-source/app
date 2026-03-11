/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 14:23:06
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/features/ev_owner/booking_info/model/user_booking_model.dart';

class EvBookingInfoState extends Equatable {
  final List<DateTime> bookedSlots;
  final DateTime selectedDate;
  final bool isAvailableDateLoading;
  final bool isBookingsLoading;
  final List<UserBookingModel> bookings;
  const EvBookingInfoState({
    required this.bookedSlots,
    required this.selectedDate,
    this.isAvailableDateLoading = false,
    this.isBookingsLoading = false,
    this.bookings = const [],
  });

  EvBookingInfoState copyWith({
    List<DateTime>? bookedSlots,
    DateTime? selectedDate,
    bool? isAvailableDateLoading,
    bool? isBookingsLoading,
    List<UserBookingModel>? bookings,
  }) {
    return EvBookingInfoState(
      bookedSlots: bookedSlots ?? this.bookedSlots,
      selectedDate: selectedDate ?? this.selectedDate,
      isAvailableDateLoading: isAvailableDateLoading ?? this.isAvailableDateLoading,
      isBookingsLoading: isBookingsLoading ?? this.isBookingsLoading,
      bookings: bookings ?? this.bookings,
    );
  }

  @override
  List<Object?> get props => [
    bookedSlots,
    selectedDate,
    isAvailableDateLoading,
    isBookingsLoading,
    bookings,
  ];
}
