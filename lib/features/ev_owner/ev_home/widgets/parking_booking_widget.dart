import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';

class BookingBottomSheet extends StatelessWidget {
  const BookingBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: CommonButton(
                buttonWidth: 200,
                suffix: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 20,
                  fontWeight: FontWeight.bold,
                ),
                titleText: AppString.schedule_booking,
                buttonColor: AppColor.secondButtonColor,
                titleColor: AppColor.white,
                onTap: () {},
              ),
            ),

            const SizedBox(height: 16),

            Row(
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
                child: const Text("Book Now", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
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
      "Date",
      const Row(
        children: [
          Expanded(child: _InputBox(text: "12")),
          SizedBox(width: 8),
          Expanded(child: _InputBox(text: "Sep")),
        ],
      ),
    );
  }

  Widget _buildPriceCard() {
    return _cardWrapper("Price", const _InputBox(text: "€20"));
  }

  Widget _buildChargerType() {
    return _cardWrapper("Charger Type", const _InputBox(text: "AC"));
  }

  Widget _buildDistance() {
    return _cardWrapper("Distance", const _InputBox(text: "12 km"));
  }

  Widget _buildTimeSection() {
    return _cardWrapper(
      "Time",
      const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("From"),
                SizedBox(height: 6),
                _InputBox(text: "Now"),
              ],
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("To"),
                SizedBox(height: 6),
                _InputBox(text: "14:00"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InputBox extends StatelessWidget {
  final String text;

  const _InputBox({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(text), const Icon(Icons.keyboard_arrow_down, size: 18)],
      ),
    );
  }
}

// How to open this bottom sheet.
