import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/features/custom_google_map/model/map_saved_points_model.dart';
import 'package:mygarage/features/ev_owner/booking/cubit/ev_booking_cubit.dart';
import 'package:mygarage/features/ev_owner/booking/cubit/ev_booking_state.dart';
import 'package:mygarage/features/ev_owner/booking/model/time_item.dart';

class ParkingBookingForm extends StatelessWidget {
  const ParkingBookingForm({
    super.key,
    this.isScheduleBooking = false,
    required this.data,
    required this.distance,
    required this.evBookingCubit,
    required this.evBookingState,
  });
  final bool isScheduleBooking;
  final MapSavedPointModel data;
  final num distance;
  final EvBookingState evBookingState;
  final EvBookingCubit evBookingCubit;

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

        CommonButton(
          buttonWidth: double.infinity,
          onTap: () {
            evBookingCubit.bookNow(
              model: data,
              onSuccess: () {
                Navigator.of(context).maybePop();
              },
            );
          },

          titleText: AppString.book_now,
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
    return _cardWrapper(AppString.date, _buildText(DateTime.now().date));
  }

  Widget _buildPriceCard() {
    return _cardWrapper(AppString.price, _buildText("€${data.price}"));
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
    return _cardWrapper(AppString.charger_type, _buildText(data.chargerType?.toUpperCase() ?? ''));
  }

  Widget _buildDistance() {
    return _cardWrapper(AppString.distance, _buildText(formatDistance()));
  }

  String formatDistance() {
    if (distance < 1000) {
      return '${distance.toInt()} m';
    } else {
      final km = distance / 1000;
      return '${km.toStringAsFixed(1)} km';
    }
  }

  Widget _buildTimeSection() {
    return _cardWrapper(
      "Time",
      Row(
        children: [
          //start time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppString.from),
                const SizedBox(height: 6),
                _InputBox(
                  hint: AppString.from,
                  items: generateFutureHours(),
                  onChanged: (value) {
                    evBookingCubit.onStartTimeChange(value);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          //end time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppString.to),
                const SizedBox(height: 6),
                _InputBox(
                  hint: AppString.to,
                  items: getNextAvailableHours(
                    DateTime.now(),
                    fromTime: DateTime.now().add(const Duration(hours: 5)),
                  ),
                  onChanged: (value) {
                    evBookingCubit.onEndTimeChange(value);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<TimeItem> generateFutureHours({DateTime? fromTime}) {
    final now = fromTime ?? DateTime.now();
    final hours = <TimeItem>[];

    hours.add(TimeItem('Now', now));

    for (var hour = now.hour + 1; hour <= 24; hour++) {
      final nextHour = DateTime(now.year, now.month, now.day, hour);
      final formatted = DateFormat('hh a').format(nextHour);
      hours.add(TimeItem(formatted, nextHour));
    }

    return hours;
  }

  List<TimeItem> getNextAvailableHours(DateTime selectedTime, {DateTime? fromTime}) {
    final startTime = fromTime ?? DateTime.now();
    final allHours = generateFutureHours(fromTime: startTime);
    allHours.removeAt(0);

    final nextHours = allHours.where((entry) => entry.dateTime.isAfter(selectedTime));

    return nextHours.toList();
  }
}

class _InputBox extends StatelessWidget {
  final String hint;
  final List<TimeItem> items;
  final void Function(DateTime) onChanged;

  const _InputBox({required this.hint, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CommonDropDown<TimeItem>(
      hint: hint,
      items: items,
      onChanged: (value) {
        if (value != null) {
          onChanged(value.dateTime);
        }
      },
      backgroundColor: Colors.white,
      textStyle: const TextStyle(color: Colors.black),
      nameBuilder: (value) => value.label,
    );
  }
}

// How to open this bottom sheet.
