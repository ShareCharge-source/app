/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 17:13:15
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';

class SpendingTileWidget extends StatelessWidget {
  final String time;
  final String date;
  final String address;
  final double amount;
  final String currencySymbol;
  final String spaceName;

  const SpendingTileWidget({
    super.key,
    required this.time,
    required this.date,
    required this.address,
    required this.amount,
    this.currencySymbol = '€',
    required this.spaceName
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7F9), // Light grey/blue background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left side: Details
          Expanded(
            child: Column(
              children: [
                CommonText(
                  text: spaceName,
                  textColor: Colors.black,
                  maxLines: 1,
                  fontSize: 16,
                  fontWeight: .w600,
                ).start,
                const SizedBox(height: 8),
                _buildRow(Icons.access_time, time),
                const SizedBox(height: 8),
                _buildRow(Icons.location_on_outlined, address),
              ],
            ),
          ),
          // Right side: Date and Amount
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(date, style: const TextStyle(color: Colors.black26, fontSize: 12)),
              const SizedBox(height: 4),
              Text(
                '$currencySymbol${amount.toInt()}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D3133),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black45),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFF9EABB8), fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
