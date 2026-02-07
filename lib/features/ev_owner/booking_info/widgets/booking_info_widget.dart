/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 16:29:21
 * @Email: km.muzahid@gmail.com
 */
import 'package:flutter/material.dart';
import 'package:mygarage/constant/app_string.dart';

class BookingInfoCard extends StatelessWidget {
  final String location;
  final String timeRange;
  final String feature; // e.g., "AC"
  final double price;
  final String userName;

  const BookingInfoCard({
    super.key,
    required this.location,
    required this.timeRange,
    required this.feature,
    required this.price,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F9F6), // Light mint background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                AppString.spot_booked,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              const Icon(Icons.bolt, color: Color(0xFF4FC3F7), size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  feature,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
              ),
            ],
          ),

          const Divider(height: 30, color: Colors.black12),

          // Data Rows
          _buildInfoRow(Icons.location_on_outlined, location),
          _buildInfoRow(Icons.access_time, timeRange),

          _buildInfoRow(Icons.payments_outlined, '€ ${price.toStringAsFixed(2)}'),
          _buildInfoRow(Icons.person_outline, userName),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4FC3F7), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
          ),
        ],
      ),
    );
  }
}
