/*
 * @Author: Km Muzahid
 * @Date: 2026-02-04 14:11:48
 * @Email: km.muzahid@gmail.com
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';
import 'package:mygarage/features/custom_google_map/cubit/map_cubit/map_cubit.dart';
import 'package:mygarage/features/custom_google_map/widgets/custom_google_map.dart';

class EvHomeScreen extends StatelessWidget {
  const EvHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      child: SafeArea(
        bottom: false,
        child: CubitScope(
          create: () => MapCubit(),
          builder: (context, cubit, state) {
            return CustomGoogleMap(
              enableReagionObserver: true,
              liteMode: false,
              headerAction: const NotificationIconWidget(
                size: 45,
                margin: EdgeInsets.only(left: 10),
                boxShadow: BoxShadow(
                  color: Colors.black38,
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ),
              widgets: (contex, state) => [],
            );
          },
        ),
      ),
    );
  }
}
