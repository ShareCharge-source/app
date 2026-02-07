import 'package:equatable/equatable.dart';

class EvBookingState extends Equatable {
  final DateTime selectedDate;
  const EvBookingState({required this.selectedDate});

  EvBookingState copyWith({DateTime? selectedDate}) {
    return EvBookingState(selectedDate: selectedDate ?? this.selectedDate);
  }

  @override
  List<Object?> get props => [selectedDate.hashCode];
}
