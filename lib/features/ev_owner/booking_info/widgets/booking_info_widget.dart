/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 16:29:21
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/features/ev_owner/booking_info/model/user_booking_model.dart';

class BookingInfoCard extends StatelessWidget {
  const BookingInfoCard({super.key, required this.booking, required this.index});

  final UserBookingModel booking;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Card(
          color: AppColor.faqColor,
          elevation: .5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          child: ExpansionTile(
            initiallyExpanded: index == 0,
            title: CommonText(
              text: booking.parkingPlace?.name ?? '',
              textAlign: TextAlign.left,
              maxLines: 4,
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
            childrenPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(height: 1, color: Colors.grey[300]),
              const SizedBox(height: 12),
              _buildInfoRow(Icons.person, booking.parkingPlaceOwner?.fullName ?? ''),
              _buildInfoRow(
                Icons.location_on_outlined,
                booking.parkingPlace?.locationAddress ?? '',
              ),
              _buildInfoRow(
                Icons.access_time,
                '${booking.startTime?.time} - ${booking.endTime?.time}',
              ),
 

              _buildInfoRow(Icons.payments_outlined, '€ ${booking.amount?.toStringAsFixed(2)}'),
              // _buildInfoRow(Icons.person_outline, booking.parkingPlace?.ownerName ??''),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
