/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/space/cubit/space_state.dart';
import 'package:mygarage/features/parking_owner/space/model/parking_place_model.dart';

class SpaceCubit extends SafeCubit<SpaceState> {
  SpaceCubit() : super(const SpaceState());
  final Debouncer _debouncer = Debouncer();
  CancelToken? cancelToken;

  void changeTab(MyBookingSpaceStatus tab) {
    emit(state.copyWith(selectedTab: tab, parkingPlace: [], isLoading: false, searchTerm: ''));
    getParkingPlace();
  }

  void changeSearchTerm(String searchTerm) {
    emit(state.copyWith(searchTerm: searchTerm));
    _debouncer.run(() {
      getParkingPlace(isRefresh: true);
    });
  }

  Future<void> getParkingPlace({int page = 1, bool isRefresh = false}) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, parkingPlace: isRefresh ? [] : null));

    if (isRefresh) {
      cancelToken?.cancel();
      cancelToken = CancelToken();
    }

    final result = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.parkingPlaceUser,
        cancelToken: cancelToken,
        method: .GET,
        queryParams: {
          if (state.selectedTab == MyBookingSpaceStatus.PENDING)
            "status": state.selectedTab.name.toLowerCase(),
          if (state.selectedTab != MyBookingSpaceStatus.PENDING)
            "isActive": state.selectedTab == MyBookingSpaceStatus.ACTIVE,
          if (state.searchTerm?.isNotEmpty == true) "searchTerm": state.searchTerm,
          if (state.selectedTab == MyBookingSpaceStatus.ACTIVE) "status": 'approved',
          "page": page,
          "limit": 10,
        },
      ),
      responseBuilder: (data) =>
          List<ParkingPlaceModel>.from(data.map((x) => ParkingPlaceModel.fromJson(x))).toList(),
    );
    cancelToken = null;
    emit(
      state.copyWith(parkingPlace: [...state.parkingPlace, ...result.data ?? []], isLoading: false),
    );
  }

  Future<void> updateSpaceStatus(int index, ParkingPlaceModel parkingPlace) async {
    final currentList = List<ParkingPlaceModel>.from(state.parkingPlace);
    final toggledStatus = !parkingPlace.isActive!;

    currentList[index] = parkingPlace.copyWith(isActive: toggledStatus);
    emit(state.copyWith(parkingPlace: currentList));

    final result = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.parkingPlaceActiveDeactive,
        method: .PATCH,
        pathParams: [parkingPlace.id.toString()],
      ),
      responseBuilder: (data) => data,
    );

    if (!result.isSuccess) {
      currentList[index] = parkingPlace;
      emit(state.copyWith(parkingPlace: currentList));
    }
  }
}
