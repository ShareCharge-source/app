/*
 * @Author: Km Muzahid
 * @Date: 2026-02-05 16:59:57
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/features/ev_owner/booking/widgets/parking_booking_form.dart';

class ParkingBookingBottomSheet extends StatelessWidget {
  const ParkingBookingBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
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
                  appRouter.push(const ScheduleBookingRoute());
                },
              ),
            ),

            const SizedBox(height: 16),

            const ParkingBookingForm(isScheduleBooking: false),
          ],
        ),
      ),
    );
  }
}
