/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';

class SpaceState extends Equatable {
  final MyBookingSpaceStatus selectedTab;
  const SpaceState({this.selectedTab = MyBookingSpaceStatus.ACTIVE});

  @override
  List<Object?> get props => [selectedTab];

  SpaceState copyWith({MyBookingSpaceStatus? selectedTab}) {
    return SpaceState(selectedTab: selectedTab ?? this.selectedTab);
  }
}
