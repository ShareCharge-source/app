/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';

class ParkingBookingState extends Equatable {
  final ParkingBookingTab selectedTab;
  final DateTime? date;
  const ParkingBookingState({this.selectedTab = ParkingBookingTab.NEW, this.date});

  @override
  List<Object?> get props => [selectedTab, date];

  ParkingBookingState copyWith({ParkingBookingTab? selectedTab, DateTime? date}) {
    return ParkingBookingState(selectedTab: selectedTab ?? this.selectedTab, date: this.date);
  }
}
