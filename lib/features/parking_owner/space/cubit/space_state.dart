/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/space/model/parking_place_model.dart';

class SpaceState extends Equatable {
  final MyBookingSpaceStatus selectedTab;
  final List<ParkingPlaceModel> parkingPlace;
  final bool isLoading;
  final String? searchTerm;
  const SpaceState({
    this.selectedTab = MyBookingSpaceStatus.ACTIVE,
    this.parkingPlace = const [],
    this.isLoading = false,
    this.searchTerm,
  });

  @override
  List<Object?> get props => [selectedTab, parkingPlace, isLoading, searchTerm];

  SpaceState copyWith({
    MyBookingSpaceStatus? selectedTab,
    List<ParkingPlaceModel>? parkingPlace,
    bool? isLoading,
    String? searchTerm,
  }) {
    return SpaceState(
      selectedTab: selectedTab ?? this.selectedTab,
      parkingPlace: parkingPlace ?? this.parkingPlace,
      isLoading: isLoading ?? this.isLoading,
      searchTerm: searchTerm ?? this.searchTerm,
    );
  }
}
