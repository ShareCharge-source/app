/*
 * @Author: Km Muzahid
 * @Date: 2026-01-07 14:10:08
 * @Email: km.muzahid@gmail.com
 */
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart'
    show LoginRoute, NavigationRoute, OnboardingRoute, SplashRoute;
import 'package:mygarage/config/storage/storage_key.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_state.dart';
import 'package:mygarage/coreFeature/auth/repository/auth_repository.dart';
import 'package:mygarage/coreFeature/navigation/cubit/navigation_cubit.dart';

class AuthCubit extends SafeCubit<AuthState> {
  AuthCubit() : super(const AuthState());
  final _delaySplash = const Duration(seconds: 3);
  final AuthRepository _authRepository = AuthRepository();

  Future<void> init() async {
    // await StorageService.instance.clearDb();
    await Future.delayed(_delaySplash);

    final roleData = await StorageService.instance.role;
    if (roleData != null) {
      Role? role;
      if (roleData == Role.PARKING_OWNER.name) {
        role = Role.PARKING_OWNER;
      } else if (roleData == Role.EV_OWNER.name) {
        role = Role.EV_OWNER;
      }
      if (role != null) {
        emit(AuthState(role: role));
        getProfile();
        appRouter.replaceAll([const NavigationRoute()]);
        return;
      }
    }
    appRouter.replace(const OnboardingRoute());

    // final accessToken = await StorageService.instance.accessToken;
    // final refreshToken = await StorageService.instance.refreshToken;
    // if ((accessToken?.isNotEmpty ?? false) && (refreshToken?.isNotEmpty ?? false)) {
    //   emit(AuthState(accessToken: accessToken!, refreshToken: refreshToken!, role: Role.));
    //   appRouter.replaceAll([const NavigationRoute()]);
    // } else {
    //   appRouter.replace(const OnboardingRoute());
    // }
  }

  Future<void> getProfile() async {
    final result = await _authRepository.getProfile();
    if (result.isSuccess) {
      emit(state.copyWith(profileModel: result.data));
    }
  }

  Future<void> updateTokens(String accessToken, String refreshToken) async {
    emit(AuthState(accessToken: accessToken, refreshToken: refreshToken));
    StorageService.instance.accessToken = accessToken;
    StorageService.instance.refreshToken = refreshToken;
  }

  Future<void> logout() async {
    // final result = await _authRepository.logout(
    //   refreshToken: state.refreshToken,
    //   accessToken: state.accessToken,
    // );
    // if (result.isSuccess) {
    //   clearTokens();
    // }

    clearTokens();
  }

  Future<void> switchRole() async {
    final role = state.role == Role.EV_OWNER ? Role.PARKING_OWNER : Role.EV_OWNER;
    emit(AuthState(role: role));
    StorageService.instance.role = role.name;
    appRouter.navigatorKey.currentContext?.read<NavigationCubit>().changeIndex(0);
    appRouter.replaceAll([const SplashRoute()]);
  }

  Future<void> clearTokens() async {
    await StorageService.instance.clearDb();
    emit(const AuthState());
    appRouter.replaceAll([const LoginRoute()]);
    appRouter.navigatorKey.currentContext?.read<NavigationCubit>().changeIndex(0);
  }
}
