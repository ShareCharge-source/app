/*
 * @Author: Km Muzahid
 * @Date: 2026-02-01 09:37:24
 * @Email: km.muzahid@gmail.com
 */
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/coreFeature/navigation/cubit/navigation_state.dart';
import 'package:mygarage/coreFeature/notification/cubit/notification_cubit.dart';

class NavigationCubit extends SafeCubit<NavigationState> {
  NavigationCubit() : super(NavigationState());

  Future<void> onInt() async {
    appRouter.navigatorKey.currentContext?.read<NotificationCubit>().getUnreadCount();
  }

  void changeIndex(int index) {
    emit(state.copyWith(currentIndex: index));
    
  }
}
