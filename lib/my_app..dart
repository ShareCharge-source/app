/*
 * @Author: Km Muzahid
 * @Date: 2026-01-07 15:37:37
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router_observer.dart';
import 'package:mygarage/config/storage/storage_key.dart';
import 'package:mygarage/config/theme/common_theme_data.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_state.dart';
import 'package:mygarage/coreFeature/language/cubit/language_cubit.dart';
import 'package:mygarage/coreFeature/language/cubit/language_state.dart';
import 'package:mygarage/coreFeature/navigation/cubit/navigation_cubit.dart';
import 'package:mygarage/coreFeature/notification/cubit/notification_cubit.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
class CustomScrollBehavior extends MaterialScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(); // or ClampingScrollPhysics, etc.
  }

  @override
  ScrollViewKeyboardDismissBehavior getKeyboardDismissBehavior(BuildContext context) {
    return ScrollViewKeyboardDismissBehavior.onDrag;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(create: (_) => ThemeCubit()..update(), lazy: false),
        // BlocProvider(create: (_) => LanguageCubit()..init(), lazy: false),
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => NotificationCubit()),
        BlocProvider(create: (_) => NavigationCubit()),
        BlocProvider(create: (_) => LanguageCubit()..init(), lazy: false),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          return MaterialApp.router(
            scrollBehavior: CustomScrollBehavior(),
            locale: state.locale,
            supportedLocales: const [
              Locale('en'), // English
              Locale('nl', 'NL'), // Dutch
            ],
            localizationsDelegates: const [
              // AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter.config(navigatorObservers: () => [AppRouterObserver()]),
            theme: commonThemeData,
            themeMode: ThemeMode.dark,
            builder: (context, child) {
              return BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return CoreKit.init(

                    appbarConfig: AppbarConfig(
                      onBack: () {
                      appRouter.pop();
                    },
                      backIcon: const Icon(Icons.arrow_back),
                    ),

                    designSize: const Size(393, 690),
                    imageBaseUrl: ApiEndPoint.instance.baseUrl,
                    navigatorKey: appRouter.navigatorKey,
                    dioServiceConfig: DioServiceConfig(
                      baseUrl: ApiEndPoint.instance.baseUrl,
                      refreshTokenEndpoint: ApiEndPoint.instance.refreshTokenEndpoint,
                      onLogout: () {
                        context.read<AuthCubit>().clearTokens();
                      },
                      enableDebugLogs: true,
                    ),
                    tokenProvider: TokenProvider(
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
                    ),
                    child: child,
                  );
                },
              );
            },
          );
        }
      ),
    );
  }
}
