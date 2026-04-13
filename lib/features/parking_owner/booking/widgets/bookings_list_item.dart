import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_cubit.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_state.dart';

class BookingsListItem extends StatelessWidget {
  const BookingsListItem({
    super.key,
    required this.state,
    required this.index,
    required this.cubit,
  });

  final ParkingBookingState state;
  final int index;
  final ParkingBookingCubit cubit;

  @override
  Widget build(BuildContext context) {
    return _buildGarageCard();
  }

  Widget _buildGarageCard() {
    final booking = state.bookingList[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonImage(
                src: Constants.sampleImage,
                width: 80,
                height: 80,
                borderRadius: 80,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        appRouter.push(
                          RattingRoute(
                            onRattingComplete: (ratting) =>
                                cubit.onRattingComplete(
                                  ratting: ratting,
                                  index: index,
                                ),
                            parkingId: booking.id,
                            userId: booking.userId?.id,
                            isReadOnly:
                                booking.isParkingOwnerReviewed != false ||
                                state.selectedTab != ParkingBookingTab.HISTORY,
                          ),
                        );
                      },
                      child: Column(
                        mainAxisAlignment: .start,
                        crossAxisAlignment: .start,
                        children: [
                          CommonText(
                            text: booking.userId?.fullName ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          CommonRatingBar(
                            rating: booking.userId?.rating ?? 0,
                            size: 18,
                            spacing: 0,
                            totalCount: booking.userId?.reviews ?? 0,
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.ev_station,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonText(
                            text:
                                "${AppString.charger_type}: ${booking.parkingPlaceId?.chargerType?.toUpperCase()}",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE1F5FE),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: CommonText(
                            text: "€${booking.amount}",
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            textColor: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.local_parking_outlined,
                          size: 15,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonText(
                            textAlign: .start,
                            text: booking.parkingPlaceId?.name ?? '',
                            fontSize: 14,
                            textColor: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    4.height,

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonText(
                            textAlign: .start,
                            text: booking.parkingPlaceId?.locationAddress ?? '',
                            maxLines: 3,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    4.height,
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        CommonText(text: booking.bookingDate?.date ?? ''),
                        const Spacer(),
                        const Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        CommonText(
                          text:
                              '${booking.startTime?.time} - ${booking.endTime?.time}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (state.selectedTab == ParkingBookingTab.NEW) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonButton(
                  buttonHeight: 40,
                  buttonWidth: 130,
                  titleText: AppString.accept,
                  onTap: () {
                    cubit.changeStatus(index, true);
                  },
                ),
                const Spacer(),
                CommonButton(
                  buttonHeight: 40,
                  buttonColor: AppColor.outlineColor,
                  borderColor: AppColor.textGray,
                  titleColor: AppColor.textGray,
                  buttonWidth: 130,
                  titleText: AppString.decline,
                  onTap: () {
                    cubit.changeStatus(index, false);
                  },
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
