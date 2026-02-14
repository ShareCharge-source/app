/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';

class ParkingBookingState extends Equatable {
  final ParkingBookingTab selectedTab;
  final bool isUpcoming;
  final DateTime? date;
  const ParkingBookingState({
    this.selectedTab = ParkingBookingTab.NEW,
    this.isUpcoming = false,
    this.date,
  });

  @override
  List<Object?> get props => [selectedTab, date, isUpcoming];

  ParkingBookingState copyWith({ParkingBookingTab? selectedTab, DateTime? date, bool? isUpcoming}) {
    return ParkingBookingState(
      selectedTab: selectedTab ?? this.selectedTab,
      date: date,
      isUpcoming: isUpcoming ?? this.isUpcoming,
    );
  }
}
