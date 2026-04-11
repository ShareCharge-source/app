/*
 * @Author: Km Muzahid
 * @Date: 2026-02-05 15:43:06
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/enums.dart';

class ParkingPointWidgets extends StatelessWidget {
  const ParkingPointWidgets({
    super.key,
    required this.isAvailable,
    required this.evType,
    required this.cost,
    required this.ratting,
    required this.totalCount,
  });

  final bool isAvailable;
  final ChargerType evType;
  final double cost;
  final int totalCount;

  final double ratting;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isAvailable)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  '${evType.name} \$$cost',

                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primary,
                  ),
                ),
                CommonRatingBar(
                  rating: ratting,
                  totalCount: totalCount,
                  size: 14,
                  spacing: 0,
                  textStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: .bold,
                    color: Colors.grey[600],
                  ),
                  allowHalf: true,
                ),
              ],
            ),
          ),
        _buildIcon(),
      ],
    );
  }

  Widget _buildIcon() {
    return Container(
      decoration: BoxDecoration(
        color: isAvailable ? AppColor.primary : Colors.red,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      padding: const EdgeInsets.all(6),
      child: const Text(
        'P',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
