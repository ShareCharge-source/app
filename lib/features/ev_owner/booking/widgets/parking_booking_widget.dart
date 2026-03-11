/*
 * @Author: Km Muzahid
 * @Date: 2026-02-05 16:59:57
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/features/custom_google_map/model/map_saved_points_model.dart';
import 'package:mygarage/features/ev_owner/booking/cubit/ev_booking_cubit.dart';
import 'package:mygarage/features/ev_owner/booking/widgets/parking_booking_form.dart';

class ParkingBookingBottomSheet extends StatelessWidget {
  const ParkingBookingBottomSheet({super.key, required this.data, required this.distance});
  final MapSavedPointModel data;
  final num distance;

  @override
  Widget build(BuildContext context) {
    return CubitScope(
      create: () => EvBookingCubit(),
      builder: (context, cubit, state) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: CommonButton(
                    buttonWidth: 200,
                    suffix: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    titleText: AppString.schedule_booking,
                    buttonColor: AppColor.secondButtonColor,
                    titleColor: AppColor.white,
                    onTap: () {
                      appRouter.push(ScheduleBookingRoute(data: data, distance: distance));
                    },
                  ),
                ),

                const SizedBox(height: 16),
        
                ParkingBookingForm(
                  isScheduleBooking: false,
                  data: data,
                  distance: distance,
                  evBookingCubit: cubit,
                  evBookingState: state,
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
