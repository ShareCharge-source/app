import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/storage/storage_key.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';

class CorekitConfigImpl extends CoreKitConfig with CoreKitConfigDefaults {
  @override
  Size get designSize => const Size(393, 690);

  @override
  AppbarConfig? get appbarConfig => AppbarConfig(
    titleAlignment: .center,
    onBack: () {
      appRouter.pop();
    },
    decoration: () => BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColor.secondary, AppColor.primary],
      ),
    ),
    backIcon: const Icon(Icons.arrow_back),
  );

  @override
  DioServiceConfig get dioConfig => DioServiceConfig(
    baseUrl: ApiEndPoint.instance.baseUrl,
    refreshTokenHeaderKey: 'refreshToken',
    refreshTokenEndpoint: ApiEndPoint.instance.refreshTokenEndpoint,
    onLogout: () {
      context.read<AuthCubit>().clearTokens();
    },
    enableDebugLogs: true,
  );

  @override
  String get imageBaseUrl => ApiEndPoint.instance.domain;

  @override
  TokenProvider get tokenProvider => TokenProvider(
    accessToken: () async => (await StorageService.instance.accessToken) ?? '',
    refreshToken: () async {
      AppLogger.debug(
        (await StorageService.instance.refreshToken).toString(),
        tag: 'refreshToken',
      );
      return (await StorageService.instance.refreshToken) ?? '';
    },
    updateTokens: (data) async {
      AppLogger.debug('Update Tokens', tag: 'updateTokens');
      await context.read<AuthCubit>().updateTokens(
        data['accessToken'],
        (await StorageService.instance.refreshToken).toString(),
      );
    },
  );
}
