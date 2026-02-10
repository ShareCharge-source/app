/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 10:51:58
 * @Email: km.muzahid@gmail.com
 */
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/space/cubit/space_state.dart';

class SpaceCubit extends SafeCubit<SpaceState> {
  SpaceCubit() : super(const SpaceState());

  void changeTab(MyBookingSpaceStatus tab) {
    emit(state.copyWith(selectedTab: tab));
  }
}
