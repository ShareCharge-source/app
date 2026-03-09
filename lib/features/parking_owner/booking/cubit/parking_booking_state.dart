/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/model/p_owner_booking_model.dart';

class ParkingBookingState extends Equatable {
  final bool isLoading;
  final List<POwnerBookingModel> bookingList;
  final ParkingBookingTab selectedTab;
  final bool isUpcoming;
  final DateTime? date;
  const ParkingBookingState({
    this.isLoading = false,
    this.bookingList = const [],
    this.selectedTab = ParkingBookingTab.NEW,
    this.isUpcoming = false,
    this.date,
  });

  @override
  List<Object?> get props => [selectedTab, date, isUpcoming, isLoading, bookingList];

  ParkingBookingState copyWith({
    ParkingBookingTab? selectedTab,
    DateTime? date,
    bool? isUpcoming,
    bool? isLoading,
    List<POwnerBookingModel>? bookingList,
  }) {
    return ParkingBookingState(
      selectedTab: selectedTab ?? this.selectedTab,
      date: date,
      isUpcoming: isUpcoming ?? this.isUpcoming,
      isLoading: isUpcoming ?? this.isLoading,
      bookingList: bookingList ?? this.bookingList
    );
  }
}
