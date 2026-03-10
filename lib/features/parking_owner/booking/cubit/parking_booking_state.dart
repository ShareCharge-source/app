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
  List<Object?> get props => [selectedTab, date.hashCode, isUpcoming, isLoading, bookingList];

  ParkingBookingState copyWith({
    ParkingBookingTab? selectedTab,
    DateTime? date,
    bool? isUpcoming,
    bool? isLoading,
    bool cleaneDate = false,
    List<POwnerBookingModel>? bookingList,
  }) {
    return ParkingBookingState(
      selectedTab: selectedTab ?? this.selectedTab,
      date: cleaneDate ? date : (date ?? this.date),
      isUpcoming: isUpcoming ?? this.isUpcoming,
      isLoading: isLoading ?? this.isLoading,
      bookingList: bookingList ?? this.bookingList
    );
  }


}
