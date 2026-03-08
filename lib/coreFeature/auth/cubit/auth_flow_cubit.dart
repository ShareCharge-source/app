/*
 * @Author: Km Muzahid
 * @Date: 2026-01-18 19:52:54
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/snackbar/snackbar.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/config/storage/storage_key.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/auth/entity/change_password_entity.dart';
import 'package:mygarage/coreFeature/auth/entity/forget_pass_entity.dart';
import 'package:mygarage/coreFeature/auth/entity/login_entity.dart';
import 'package:mygarage/coreFeature/auth/entity/signup_entity.dart';
import 'package:mygarage/coreFeature/auth/repository/auth_repository.dart';

class AuthFlowCubit extends SafeCubit<bool> {
  AuthFlowCubit(this.authCubit) : super(false);
  final AuthCubit authCubit;
  final AuthRepository _authRepository = AuthRepository();

  Future<void> login(LoginEntity entity) async {
    emit(true);
    final result = await _authRepository.login(entity);
    emit(false);
    if (result.isSuccess && result.data['success'] != false) {
      await authCubit.updateTokens(
        result.data?['accessToken'] ?? '',
        result.data?['refreshToken'] ?? '',
      );
      StorageService.instance.role = entity.role!.name;
      appRouter.replaceAll([const SplashRoute()]);
    } else {
      showSnackBar(result.message ?? '', type: SnackBarType.error);
      if (result.data['success'] == false && result.data['token'] != null) {
        appRouter.push(
          SendOtpRoute(
            onSuccess: ({required email, required token}) async {
              final loginEntity = LoginEntity();
              loginEntity.email = email;
              loginEntity.password = entity.password;
              loginEntity.role = entity.role;
              login(loginEntity);
            },
            username: entity.email!,
            showSendToField: true,
            token: result.data['token'] ?? '',
          ),
        );
      }
    }
  }

  Future<void> signup(SignUpEntity entity) async {
    emit(true);
    final result = await _authRepository.signup(entity);
    emit(false);
    if (result.isSuccess) {
      appRouter.push(
        SendOtpRoute(
          onSuccess: ({required email, required token}) async {
            final loginEntity = LoginEntity();
            loginEntity.email = email;
            loginEntity.password = entity.password;
            loginEntity.role = entity.role;
            login(loginEntity);
          },
          username: entity.email!,
          showSendToField: true,
          token: result.data['createUserToken'],
        ),
      );
    } else {
      showSnackBar(result.message ?? '', type: SnackBarType.error);
    }
  }

  Future<void> resetPassword(ForgetPassEntity entity) async {
    if (entity.verificationToken == null) {
      return;
    }
    emit(true);
    final result = await _authRepository.resetPassword(entity, entity.verificationToken!);
    emit(false);
    if (result.isSuccess) {
      appRouter.replaceAll([const LoginRoute()]);
    } else {
      showSnackBar(result.message ?? '', type: SnackBarType.error);
    }
  }

  Future<void> changePassword(ChangePasswordEntity entity) async {
    emit(true);
    final result = await _authRepository.changePassword(entity);
    emit(false);
    if (result.isSuccess) {
      appRouter.replaceAll([const LoginRoute()]);
    } else {
      showSnackBar(result.message ?? '', type: SnackBarType.error);
    }
  }


}
