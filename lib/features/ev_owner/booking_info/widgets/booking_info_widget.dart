/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 16:29:21
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/ev_owner/booking_info/cubit/ev_booking_info_cubit.dart';
import 'package:mygarage/features/ev_owner/booking_info/cubit/ev_booking_info_state.dart';
import 'package:mygarage/features/ev_owner/booking_info/model/user_booking_model.dart';

class BookingInfoCard extends StatelessWidget {
  const BookingInfoCard({
    super.key,
    required this.booking,
    required this.index,
    required this.cubit,
    required this.state,
  });

  final UserBookingModel booking;
  final EvBookingInfoCubit cubit;
  final EvBookingInfoState state;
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
            initiallyExpanded: true,
            title: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      appRouter.push(
                        RattingRoute(
                          parkingId: booking.parkingPlaceId?.Id,
                          isReadOnly: booking.isUserReviewed != false,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisAlignment: .start,
                      crossAxisAlignment: .start,
                      children: [
                        CommonText(
                          text: booking.parkingPlaceId?.name ?? '',
                          textAlign: TextAlign.left,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          preventScaling: true,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        CommonRatingBar(
                          rating: booking.parkingPlaceId?.rating ?? 0,
                          size: 18,
                          spacing: 0,
                          totalCount: booking.parkingPlaceId?.reviews ?? 0,
                        ),
                      ],
                    ),
                  ),
                ),
                const Icon(Icons.bolt, color: Colors.cyan, size: 18),
                CommonText(
                  text:
                      booking.parkingPlaceId?.chargerType?.toUpperCase() ?? '',
                  fontSize: 14,
                ),
              ],
            ),

            childrenPadding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 4.0,
            ),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(height: 1, color: Colors.grey[300]),
              const SizedBox(height: 12),
              _buildInfoRow(
                Icons.person,
                booking.parkingPlaceOwnerId?.fullName ?? '',
              ),
              _buildInfoRow(
                Icons.location_on_outlined,
                booking.parkingPlaceId?.locationAddress ?? '',
              ),
              _buildInfoRow(
                Icons.access_time,
                '${DateTime.tryParse(booking.startTime ?? '')?.time} - ${DateTime.tryParse(booking.endTime ?? '')?.time}',
              ),

              _buildInfoRow(
                Icons.payments_outlined,
                '€ ${booking.amount?.toStringAsFixed(2)}',
                isLast: true,
                bookingId: booking.Id,
              ),

              // _buildInfoRow(Icons.person_outline, booking.parkingPlace?.ownerName ??''),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String text, {
    bool isLast = false,
    String? bookingId,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4FC3F7), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
          ),
          if (isLast) ...[
            const Spacer(),
            if (booking.status == 'accept' && booking.isPaid == false)
              CommonButton(
                titleText: AppString.pay_now,
                isLoading: state.isPaymentLoading,
                onTap: () {
                  cubit.payBooking(bookingId ?? '', index);
                },
              ),
            if (booking.status == 'pending' && booking.isPaid == false)
              CommonText(
                text: MyBookingSpaceStatus.PENDING.translate,
                backgroundColor: Colors.amber.shade100,
                left: 10,
                right: 10,
                borderRadious: 20,
                style: const TextStyle(
                  color: Colors.orangeAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
