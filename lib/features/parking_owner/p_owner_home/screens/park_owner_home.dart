/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 15:52:17
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/bloc/cubit_scope_value.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/navigation/common_cubit/parking_overview_cubit.dart';
import 'package:mygarage/coreFeature/navigation/common_model/parking_overview.dart';

class ParkOwnerHome extends StatelessWidget {
  const ParkOwnerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      body: Padding(
        padding: Constants.bodyPadding,
        child: SmartListLoader(
          itemCount: 20,
          appbar: _header(context),
          itemBuilder: (context, index) {
            return _buildBookingItem(
              index % 2 == 0 ? MyBookingSpaceStatus.ACTIVE : MyBookingSpaceStatus.PENDING,
            );
          },
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return CubitScopeValue(
      cubit: context.read<ParkingOverviewCubit>()..getParkingOverview(),
      builder: (context, _, state) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    AppString.active_sessions,
                    state.value.allActiveSession.toString(),
                    Icons.directions_car,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    AppString.pending_sessions,
                    state.value.allPendingSession.toString(),
                    Icons.assignment_late,
                    Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Total Earning Card
            _buildEarningCard(state.value),
            15.height,
            _onColapse(),
          ],
        );
      }
    );
  }

  Widget _onColapse() => Row(
    children: [
      CommonText(
        text: AppString.today_bookings,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textColor: Colors.black,
        bottom: 8,
      ),
    ],
  );

  Widget _buildStatCard(String title, String value, IconData icon, Color color, {String? subText}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: title,
            fontSize: 14,
            textColor: Colors.grey,
            suffix: Icon(icon, color: color, size: 20),
          ),
 
          CommonText(text: value, fontSize: 24, textColor: color),
          if (subText != null) CommonText(text: subText, fontSize: 12, textColor: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildEarningCard(ParkingOverviewModel state) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F9F6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppString.total_earning, style: const TextStyle(color: Colors.blueGrey)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppString.this_month,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            state.totalEarningForthisMonths.toString(),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingItem(MyBookingSpaceStatus status) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const CommonImage(
              src: 'https://picsum.photos/id/1/200/300',
              size: 50,
              borderRadius: 50,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CommonText(
                        text: 'Marcus Chen',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: CommonText(
                          text: status.name.capitalizeFirst,
                          fontSize: 12,
                          textColor: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.bolt, size: 12, color: AppColor.textGray),
                      CommonText(
                        text: "${AppString.charger_type}: AC",
                        fontSize: 12,
                        textColor: AppColor.textGray,
                      ),
                      const Spacer(),
                      const CommonText(
                        text: "€12.00",
                        left: 10,
                        right: 10,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        backgroundColor: Color(0xFFF1F9F6),
                        textColor: Colors.black,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 12, color: AppColor.textGray),
                      4.width,
                      CommonText(text: "12-12-2024", fontSize: 12, textColor: AppColor.textGray),
                      12.width,
                      Icon(Icons.access_time, size: 12, color: AppColor.textGray),
                      4.width,
                      CommonText(
                        text: "10:00 AM - 12:00 PM",
                        fontSize: 11,
                        textColor: AppColor.textGray,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
