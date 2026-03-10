/*
 * @Author: Km Muzahid
 * @Date: 2026-02-14 09:47:38
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/model/p_owner_booking_model.dart';

class BookingActiveProgress extends StatelessWidget {
  const BookingActiveProgress({super.key, required this.model});
  final POwnerBookingModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400, // Fixed width for demonstration
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Row: Profile and Status
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonImage(src: model.userId?.profile ?? '', size: 60, borderRadius: 60),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: model.userId?.fullName ?? '',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    4.height,
                    
                    Row(
                      children: [
                        Icon(Icons.power_outlined, size: 18, color: Colors.blueGrey.shade300),
                        4.width,
                        CommonText(
                          text:
                              '${AppString.charger_type}: ${model.parkingPlaceId?.chargerType?.toUpperCase()}',
                          fontSize: 14,
                          textColor: Colors.blueGrey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: CommonText(
                  text: AppString.ongoing,
                  textColor: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // Center Section: Timer
          CommonText(
            text: AppString.time_remaining,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            textColor: Colors.black87,
          ),
          8.height,
          CommonText(
            text: formatDuration(DateTime.now(), model.endTime),
            fontSize: 24,
            fontWeight: FontWeight.bold,
            textColor: const Color(0xFF42BEF5), // Bright blue from image
          ),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: calculateTimeProgress(
                model.startTime,
                model.endTime,
                DateTime.now(),
              ), // Set progress here
              minHeight: 8,
              backgroundColor: Colors.grey.shade100,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF42BEF5)),
            ),
          ),
          12.height,

          // Bottom Row: Metadata and Action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: '${AppString.started}:  ${model.startTime?.time}',
                fontSize: 14,
                textColor: Colors.black.withOpacity(0.7),
              ),
              CommonText(
                text: AppString.end_session,
                fontSize: 16,
                textColor: Colors.redAccent,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String formatDuration(DateTime? start, DateTime? end) {
    if (start == null || end == null) return "00:00:00";

    final duration = end.difference(start);

    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

    return "$hours:$minutes:$seconds";
  }

  double calculateTimeProgress(DateTime? start, DateTime? end, DateTime current) {
    if (start == null || end == null) return 0.0;
    if (current.isBefore(start)) return 0.0;
    if (current.isAfter(end)) return 1.0;

    final totalDuration = end.difference(start).inSeconds;
    if (totalDuration == 0) return 1.0;

    final elapsed = current.difference(start).inSeconds;
    return elapsed / totalDuration;
  }
}
