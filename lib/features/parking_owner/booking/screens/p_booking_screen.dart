/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 15:52:17
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_cubit.dart';
import 'package:mygarage/features/parking_owner/booking/cubit/parking_booking_state.dart';
import 'package:mygarage/features/parking_owner/booking/widgets/booking_active_progress.dart';
import 'package:mygarage/features/parking_owner/booking/widgets/bookings_list_item.dart';

class PBookingScreen extends StatelessWidget {
  const PBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CubitScope(
        create: () => ParkingBookingCubit()..getBookingList(),
        builder: (context, cubit, state) {
          return SmartListLoader(
            padding: Constants.bodyPadding,
            onRefresh: () => cubit.getBookingList(isRefresh: true),
            onLoadMore: (page) => cubit.getBookingList(page: page),
            isLoading: state.isLoading,
            appbar: Padding(
              padding: Constants.bodyPadding,
              child: Column(
                children: [
                  // _summery(),
                  // 6.height,
                  _buildSegmentedTab(cubit, state),
                  4.height,
                  _search(cubit, state),
                ],
              ),
            ),
            onColapsAppbar: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [_buildSegmentedTab(cubit, state), 4.height, _search(cubit, state)],
              ),
            ),
            itemCount: state.bookingList.length,
            itemBuilder: (context, index) {
              if (state.selectedTab == ParkingBookingTab.ACTIVE && state.isUpcoming == false) {
                return BookingActiveProgress(model: state.bookingList[index]);
              }
              return BookingsListItem(state: state, index: index, cubit: cubit);
            },
          );
        },
      ),

      // floatingActionButton: FloatingActionButton(
      //   shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(50))),
      //   onPressed: () {
      //     appRouter.push(const AddNewSpaceRoute());
      //   },
      //   backgroundColor: AppColor.secondary,
      //   child: const Icon(Icons.add, size: 35, color: Colors.white),
      // ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          IgnorePointer(
            child: Radio<String>(
              value: label,
              activeColor: AppColor.secondary,
              visualDensity: VisualDensity.compact,
            ),
          ),
          CommonText(
            right: 10,
            text: label,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _search(ParkingBookingCubit cubit, ParkingBookingState state) {
    if (state.selectedTab == ParkingBookingTab.ACTIVE) {
      return _buildSubTab(cubit, state);
    }
 
    final selected = state.date == null ? "All" : "Date";

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 50,
            child: CommonTextField(
              validationType: ValidationType.notRequired,
              hintText: AppString.search_spaces,
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              backgroundColor: const Color(0xFFE8F3F1),
              borderRadius: 8,
              onChanged: (value) {
                cubit.changeSearchTerm(value);
              },
              borderColor: AppColor.background,
            ),
          ),
        ),
        4.width,

        if (state.selectedTab != ParkingBookingTab.ACTIVE)
          RadioGroup(
            groupValue: selected,
            onChanged: (value) async {},
            child: Row(
              children: [
                GestureDetector(
                  onTap: () async {
                    final date = await pickDate(state.date);
                    cubit.changeDate(date);
                  },
                  child: _buildFilterChip("Date"),
                ),
                4.width,
                GestureDetector(
                  onTap: () {
                    cubit.changeDate(null);
                  },
                  child: _buildFilterChip("All"),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Future<DateTime?> pickDate(DateTime? selectedDate) async {
    final date = await showDatePicker(
      context: appRouter.navigatorKey.currentContext!,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primary,
              onPrimary: AppColor.onPrimary,
              onSurface: const Color(0xFF111827),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColor.primary),
            ),
            dialogTheme: DialogThemeData(backgroundColor: AppColor.background),
          ),
          child: child!,
        );
      },
    );

    return date;
  }

  Widget _buildSegmentedTab(ParkingBookingCubit cubit, ParkingBookingState state) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F3F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: ParkingBookingTab.values.map((tab) {
          final isSelected = state.selectedTab == tab;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                cubit.changeTab(tab);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF1B5E20) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: CommonText(
                    text: tab.translate,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSubTab(ParkingBookingCubit cubit, ParkingBookingState state) {
    return Row(
      children: [
        Expanded(child: _tabBuilder(state.isUpcoming == false, AppString.active_sessions, cubit)),
        Expanded(child: _tabBuilder(state.isUpcoming == true, AppString.upcoming_sessions, cubit)),
      ],
    );
  }

  GestureDetector _tabBuilder(bool isSelected, tab, ParkingBookingCubit cubit) {
    return GestureDetector(
      onTap: () {
        cubit.changeUpcoming();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(
              width: 2,
              color: isSelected ? const Color(0xFF1B5E20) : Colors.transparent,
            ),
          ),
        ),
        child: Center(
          child: CommonText(
            text: tab,
            style: TextStyle(
              color: isSelected ? const Color(0xFF1B5E20) : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
