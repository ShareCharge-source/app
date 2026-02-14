import 'package:core_kit/button/common_button.dart';
import 'package:core_kit/image/common_image.dart';
import 'package:core_kit/text/common_text.dart';
import 'package:core_kit/utils/core_screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_state.dart';

class BookingsListItem extends StatelessWidget {
  const BookingsListItem({super.key, required this.state});
  final ParkingBookingState state;

  @override
  Widget build(BuildContext context) {
    return _buildGarageCard();
  }

  Widget _buildGarageCard() {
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
              CommonImage(src: Constants.sampleImage, width: 80, height: 80, borderRadius: 80),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CommonText(
                      text: 'Marcus Chen',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.ev_station, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        CommonText(
                          text: "${AppString.charger_type}: AC",
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE1F5FE),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            "€12.00",
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                    const Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: Colors.grey),
                        SizedBox(width: 4),
                        Expanded(
                          child: CommonText(
                            text: "Street 12, lane 3, Green avenue, LA",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    4.height,
                    const Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                        SizedBox(width: 4),
                        CommonText(text: '12-12-2024'),
                        Spacer(),
                        Icon(Icons.access_time, size: 14, color: Colors.grey),
                        SizedBox(width: 4),
                        CommonText(text: '10:00 AM - 12:00 PM'),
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
                  onTap: () {},
                ),
                const Spacer(),
                CommonButton(
                  buttonHeight: 40,
                  buttonColor: AppColor.outlineColor,
                  borderColor: AppColor.textGray,
                  titleColor: AppColor.textGray,
                  buttonWidth: 130,
                  titleText: AppString.decline,
                  onTap: () {},
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
