import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/constant/app_string.dart';

class ParkingBookingForm extends StatelessWidget {
  const ParkingBookingForm({super.key, this.isScheduleBooking = false});
  final bool isScheduleBooking;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isScheduleBooking
            ? _buildPriceCard()
            : Row(
                children: [
                  Expanded(child: _buildDateCard()),
                  const SizedBox(width: 12),
                  Expanded(child: _buildPriceCard()),
                ],
              ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(child: _buildChargerType()),
            const SizedBox(width: 12),
            Expanded(child: _buildDistance()),
          ],
        ),

        const SizedBox(height: 12),

        _buildTimeSection(),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF166534),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(
              AppString.book_now,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _cardWrapper(String title, Widget child) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F6F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _buildDateCard() {
    return _cardWrapper(
      AppString.date,
      Row(
        children: [
          Expanded(
            child: _InputBox(
              hint: AppString.date,
              items: List.generate(30, (index) => "${index + 1}"),
              onChanged: (value) {},
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _InputBox(
              hint: AppString.month,
              items: const [
                'Jan',
                'Feb',
                'Mar',
                'Apr',
                'May',
                'Jun',
                'Jul',
                'Aug',
                'Sep',
                'Oct',
                'Nov',
                'Dec',
              ],
              onChanged: (value) {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceCard() {
    return _cardWrapper(AppString.price, _buildText("€20"));
  }

  Container _buildText(String text) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
      height: 45.h,
      child: CommonText(text: text, backgroundColor: Colors.white, borderColor: Colors.white),
    );
  }

  Widget _buildChargerType() {
    return _cardWrapper(AppString.charger_type, _buildText("AC"));
  }

  Widget _buildDistance() {
    return _cardWrapper(AppString.distance, _buildText("12 km"));
  }

  Widget _buildTimeSection() {
    return _cardWrapper(
      "Time",
      Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppString.from),
                const SizedBox(height: 6),
                _InputBox(
                  hint: AppString.from,
                  items: const [
                    'Now',
                    '02 AM',
                    '03 AM',
                    '04 AM',
                    '05 AM',
                    '06 AM',
                    '07 AM',
                    '08 AM',
                    '09 AM',
                    '10 AM',
                    '11 AM',
                    '12 PM',
                    '01 PM',
                    '02 PM',
                    '03 PM',
                    '04 PM',
                    '05 PM',
                    '06 PM',
                    '07 PM',
                    '08 PM',
                    '09 PM',
                    '10 PM',
                    '11 PM',
                    '12 AM',
                  ],
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppString.to),
                const SizedBox(height: 6),
                _InputBox(
                  hint: AppString.to,
                  items: const [
                    '01 AM',
                    '02 AM',
                    '03 AM',
                    '04 AM',
                    '05 AM',
                    '06 AM',
                    '07 AM',
                    '08 AM',
                    '09 AM',
                    '10 AM',
                    '11 AM',
                    '12 PM',
                    '01 PM',
                    '02 PM',
                    '03 PM',
                    '04 PM',
                    '05 PM',
                    '06 PM',
                    '07 PM',
                    '08 PM',
                    '09 PM',
                    '10 PM',
                    '11 PM',
                    '12 AM',
                  ],
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InputBox extends StatelessWidget {
  final String hint;
  final List<String> items;
  final void Function(String) onChanged;

  const _InputBox({required this.hint, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CommonDropDown(
      hint: hint,
      items: items,
      onChanged: (value) {
        if (value != null) {
          onChanged(value);
        }
      },
      backgroundColor: Colors.white,
      textStyle: const TextStyle(color: Colors.black),
      nameBuilder: (value) => value,
    );
  }
}

// How to open this bottom sheet.
