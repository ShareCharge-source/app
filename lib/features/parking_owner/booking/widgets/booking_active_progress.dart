/*
 * @Author: Km Muzahid
 * @Date: 2026-02-14 09:47:38
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/image/common_image.dart';
import 'package:core_kit/text/common_text.dart';
import 'package:core_kit/utils/core_screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';

class BookingActiveProgress extends StatelessWidget {
  const BookingActiveProgress({super.key});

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
              CommonImage(src: Constants.sampleImage, size: 60, borderRadius: 60),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CommonText(
                      text: 'Marcus Chen',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    4.height,
                    Row(
                      children: [
                        Icon(Icons.power_outlined, size: 18, color: Colors.blueGrey.shade300),
                        4.width,
                        const CommonText(
                          text: 'Charger Type: AC',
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
          const CommonText(
            text: '01:11:05',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            textColor: Color(0xFF42BEF5), // Bright blue from image
          ),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.7, // Set progress here
              minHeight: 8,
              backgroundColor: Colors.grey.shade100,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF42BEF5)),
            ),
          ),
          8.height,

          // Bottom Row: Metadata and Action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: '${AppString.started}: 10:00 AM',
                fontSize: 14,
                textColor: Colors.black.withOpacity(0.7),
              ),
              TextButton(
                onPressed: () {},
                child: CommonText(
                  text: AppString.end_session,
                  fontSize: 16,
                  textColor: Colors.redAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
