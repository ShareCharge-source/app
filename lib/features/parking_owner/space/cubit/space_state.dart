/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';

class SpaceState extends Equatable {
  final BookingStatus selectedTab;
  const SpaceState({this.selectedTab = BookingStatus.ACTIVE});

  @override
  List<Object?> get props => [selectedTab];

  SpaceState copyWith({BookingStatus? selectedTab}) {
    return SpaceState(selectedTab: selectedTab ?? this.selectedTab);
  }
}
