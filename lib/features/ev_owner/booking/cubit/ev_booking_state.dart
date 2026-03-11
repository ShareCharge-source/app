import 'package:equatable/equatable.dart';

class EvBookingState extends Equatable {
  final DateTime selectedDate;
  final bool isBookingLoading;
  final DateTime? startBookingTime;
  final DateTime? endBookingTime;
  const EvBookingState({
    required this.selectedDate,
    this.isBookingLoading = false,
    this.endBookingTime,
    this.startBookingTime,
  });

  EvBookingState copyWith({
    DateTime? selectedDate,
    bool? isBookingLoading,
    DateTime? startBookingTime,
    DateTime? endBookingTime,
  }) {
    return EvBookingState(
      selectedDate: selectedDate ?? this.selectedDate,
      isBookingLoading: isBookingLoading ?? this.isBookingLoading,
      startBookingTime: startBookingTime ?? this.startBookingTime,
      endBookingTime: endBookingTime ?? this.endBookingTime,
    );
  }

  @override
  List<Object?> get props => [
    selectedDate.hashCode,
    isBookingLoading,
    startBookingTime,
    endBookingTime,
  ];
}
