/*
 * @Author: Km Muzahid
 * @Date: 2026-02-04 14:11:48
 * @Email: km.muzahid@gmail.com
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';
import 'package:mygarage/features/custom_google_map/cubit/map_cubit/map_cubit.dart';
import 'package:mygarage/features/custom_google_map/widgets/custom_google_map.dart';
import 'package:mygarage/features/ev_owner/booking/widgets/parking_point_widgets.dart';

class EvHomeScreen extends StatelessWidget {
  const EvHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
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
                boxShadow: BoxShadow(color: Colors.black38, blurRadius: 10, offset: Offset(0, 2)),
              ),
              widgets: (contex, state) => [
                // Align(
                //   alignment: Alignment.topCenter,
                //   child: SafeArea(
                //     child: Padding(
                //       padding: const EdgeInsets.symmetric(horizontal: 16),
                //       child: Row(
                //         children: [
                //           Expanded(
                //             child: CommonText(
                //               backgroundColor: Colors.white,
                //               top: 8,
                //               bottom: 8,
                //               left: 10,
                //               right: 10,
                //               borderRadious: 8,
                //               textColor: AppColor.textGray,
                //               preffix: const Icon(Icons.location_on, color: Colors.cyan),
                //               text: 'XYZ, USA',
                //             ),
                //           ),
                //           20.width,
                //           const NotificationIconWidget(),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
                const Positioned(
                  top: 150,
                  left: 20,
                  child: ParkingPointWidgets(isAvailable: false, evType: ChargerType.AC, cost: 10),
                ),
                const Positioned(
                  top: 200,
                  left: 100,
                  child: ParkingPointWidgets(isAvailable: true, evType: ChargerType.AC, cost: 10),
                ),
                const Positioned(
                  top: 250,
                  left: 20,
                  child: ParkingPointWidgets(isAvailable: false, evType: ChargerType.DC, cost: 10),
                ),
                const Positioned(
                  top: 250,
                  left: 20,
                  child: ParkingPointWidgets(isAvailable: true, evType: ChargerType.DC, cost: 20),
                ),
              ],
            );
          },
        ),
      ),
    );
    
  }
}
