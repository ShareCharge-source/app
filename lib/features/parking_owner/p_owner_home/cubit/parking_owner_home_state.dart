import 'package:equatable/equatable.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/model/p_owner_booking_model.dart';

class ParkingOwnerHomeState extends Equatable {
  final bool isLoading;
  final List<POwnerBookingModel> bookingList;

  const ParkingOwnerHomeState({required this.isLoading, required this.bookingList});

  ParkingOwnerHomeState copyWith({bool? isLoading, List<POwnerBookingModel>? bookingList}) {
    return ParkingOwnerHomeState(
      isLoading: isLoading ?? this.isLoading,
      bookingList: bookingList ?? this.bookingList,
    );
  }

  @override
  List<Object?> get props => [isLoading, bookingList];
}
