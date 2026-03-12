/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 14:20:57
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/text/common_text.dart';
import 'package:core_kit/utils/core_screen_utils.dart';
import 'package:core_kit/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';
import 'package:mygarage/features/ev_owner/booking_info/cubit/ev_booking_info_cubit.dart';
import 'package:mygarage/features/ev_owner/booking_info/widgets/booking_info_widget.dart';
import 'package:table_calendar/table_calendar.dart';

class EvBookingInfoScreen extends StatelessWidget {
  const EvBookingInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(
        title: AppString.booking_info,
        disableBack: true,
        hideBack: true,
        actions: [const NotificationIconWidget()],
      ),
      body: CubitScope(
        create: () => EvBookingInfoCubit()..init(),
        builder: (context, cubit, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: Constants.bodyPadding,
              child: Column(
                children: [
                  20.height,
                  CommonText(
                    text: AppString.select_date_to_view_info,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ).start,
                  TableCalendar(
                    focusedDay: state.selectedDate,
                    firstDay: DateTime(2025, 1, 1),
                    lastDay: DateTime(2100, 12, 31),

                    selectedDayPredicate: (day) { 
                      return isSameDay(state.selectedDate, day);
                    },
                    onDaySelected: (selectedDay, focusedDay) { 
                      cubit.selectDate(selectedDay);
                    },

                    enabledDayPredicate: (day) {
                      final isBooked = state.bookedSlots.any(
                        (e) => isSameDay(DateTime(e.year, e.month, e.day), day),
                      );

                      return isBooked;
                    },

                    holidayPredicate: (day) {
                      final now = DateTime.now();
                      final today = DateTime(now.year, now.month, now.day);

                      final isBooked = state.bookedSlots.any(
                        (e) => isSameDay(DateTime(e.year, e.month, e.day), day),
                      );

                      final isPast = day.isBefore(today);

                      return isBooked && isPast;
                    },

                    headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
                    calendarStyle: CalendarStyle(
                      holidayDecoration: BoxDecoration(
                        color: AppColor.textGray,
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                      ),
                      holidayTextStyle: const TextStyle(color: Colors.white),
                      todayDecoration: BoxDecoration(
                        color: Colors.cyan,
                        shape: BoxShape.rectangle,
                        border: Border.all(color: Colors.blue),
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                      ),
                      selectedDecoration: BoxDecoration(
                        color: AppColor.primary,
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                      ),
                      weekendDecoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                      weekendTextStyle: const TextStyle(color: Colors.white),
                      defaultDecoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                      defaultTextStyle: const TextStyle(color: Colors.white),
                    ),
                  ),
                  20.height,
                  
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.bookings.length,
                    itemBuilder: (_, index) =>
                        BookingInfoCard(
                      booking: state.bookings[index],
                      index: index,
                      cubit: cubit,
                      state: state,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
