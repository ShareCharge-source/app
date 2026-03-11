/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 11:03:16
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/features/custom_google_map/model/map_saved_points_model.dart';
import 'package:mygarage/features/ev_owner/booking/cubit/ev_booking_cubit.dart';
import 'package:mygarage/features/ev_owner/booking/widgets/parking_booking_form.dart';
import 'package:table_calendar/table_calendar.dart';

@RoutePage()
class ScheduleBookingScreen extends StatelessWidget {
  const ScheduleBookingScreen({super.key, required this.data, required this.distance});
  final MapSavedPointModel data;
  final num distance;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(title: AppString.schedule_booking),
      body: CubitScope(
        create: () => EvBookingCubit(),
        builder: (context, cubit, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: Constants.bodyPadding,
              child: Column(
                children: [
                  20.height,
                  CommonText(
                    text: AppString.select_a_date_for_booking,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ).start,
                  TableCalendar(
                    focusedDay: state.selectedDate,
                    firstDay: DateTime.now(),
                    lastDay: DateTime(2100, 12, 31),

                    selectedDayPredicate: (day) {
                      return isSameDay(state.selectedDate, day);
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      cubit.onBookingDateChanged(selectedDay);
                    },
                    headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
                    calendarStyle: CalendarStyle(
                      todayDecoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                      selectedDecoration: BoxDecoration(
                        color: AppColor.primary,
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                      ),
                      weekendDecoration: BoxDecoration(
                        color: AppColor.outlineColor,
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                      ),
                      defaultDecoration: BoxDecoration(
                        color: AppColor.outlineColor,
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                      ),
                      defaultTextStyle: const TextStyle(color: Colors.black),
                    ),
                  ),
                  20.height,
                  ParkingBookingForm(
                    isScheduleBooking: true,
                    data: data,
                    distance: distance,
                    evBookingCubit: cubit,
                    evBookingState: state,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
