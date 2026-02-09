/*
 * @Author: Km Muzahid
 * @Date: 2026-02-05 15:43:06
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/ev_owner/booking/widgets/parking_booking_widget.dart';

class ParkingPointWidgets extends StatelessWidget {
  const ParkingPointWidgets({
    super.key,
    required this.isAvailable,
    required this.evType,
    required this.cost,
  });
  final bool isAvailable;
  final ChargerType evType;
  final double cost;

  @override
  Widget build(BuildContext context) {
    if (!isAvailable) {
      return _buildIcon();
    }
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          useRootNavigator: true,
          isDismissible: true,
          useSafeArea: true,
          enableDrag: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          builder: (_) => const ParkingBookingBottomSheet(),
        );
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
            child: CommonText(
              text: '${evType.name} \$$cost',
              fontSize: 14,
              fontWeight: FontWeight.bold,
              textColor: AppColor.primary,
            ),
          ),
          _buildIcon(),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      decoration: BoxDecoration(
        color: isAvailable ? AppColor.primary : Colors.red,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
      ),
      padding: const EdgeInsets.all(4),
      child: const CommonText(
        text: 'P',
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textColor: Colors.white,
      ),
    );
  }
}
