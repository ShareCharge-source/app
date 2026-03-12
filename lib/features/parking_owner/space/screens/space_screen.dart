/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 15:52:17
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/bloc/cubit_scope_value.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/navigation/common_cubit/parking_overview_cubit.dart';
import 'package:mygarage/features/parking_owner/space/cubit/space_cubit.dart';
import 'package:mygarage/features/parking_owner/space/cubit/space_state.dart';
import 'package:mygarage/features/parking_owner/space/model/parking_place_model.dart';

class SpaceScreen extends StatelessWidget {
  const SpaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CubitScope(
        create: () => SpaceCubit()..getParkingPlace(),
        builder: (context, cubit, state) {
          return SmartListLoader(
            isLoading: state.isLoading,
            limit: 10,
            onRefresh: () {
              cubit.getParkingPlace(isRefresh: true);
            },
            onLoadMore: (page) {
              cubit.getParkingPlace(page: page);
            },
            padding: Constants.bodyPadding,
            appbar: Padding(
              padding: Constants.bodyPadding,
              child: Column(
                children: [
                  _summery(context),
                  6.height,
                  _buildSegmentedTab(cubit, state),
                  4.height,
                  _search(cubit),
                ],
              ),
            ),
            onColapsAppbar: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(children: [_buildSegmentedTab(cubit, state), 4.height, _search(cubit)]),
            ),
            itemCount: state.parkingPlace.length,
            itemBuilder: (context, index) {
              final parkingPlace = state.parkingPlace[index];
              return _buildGarageCard(
                parkingPlace.name ?? '',
                "€${parkingPlace.price}/hr",
                state,
                index,
                parkingPlace,
                cubit,
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(50))),
        onPressed: () {
          appRouter.push(const AddNewSpaceRoute());
        },
        backgroundColor: AppColor.secondary,
        child: const Icon(Icons.add, size: 35, color: Colors.white),
      ),
    );
  }

  Widget _search(SpaceCubit cubit) {
    return CommonTextField(
      validationType: ValidationType.notRequired,
      hintText: AppString.search_spaces,
      prefixIcon: const Icon(Icons.search, color: Colors.grey),
      backgroundColor: const Color(0xFFE8F3F1),
      borderRadius: 12,
      borderColor: AppColor.background,
      onChanged: (value) {
        cubit.changeSearchTerm(value);
      },
    );
  }

  Widget _summery(BuildContext context) {
    return CubitScopeValue(
      cubit: context.read<ParkingOverviewCubit>()..getParkingOverview(),
      builder: (context, cubit, state) {
        return Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                AppString.active_spaces,
                state.value.activeSpaces.toString(),
                const Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildSummaryCard(
                AppString.total_spaces,
                state.value.totalSpaces.toString(),
                const Color(0xFFF9A825),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryCard(String title, String count, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: title,
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          ),
          8.height,
          CommonText(
            text: count,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedTab(SpaceCubit cubit, SpaceState state) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F3F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: MyBookingSpaceStatus.values.map((tab) {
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

  Widget _buildGarageCard(
    String name,
    String price,
    SpaceState state,
    int index,
    ParkingPlaceModel parkingPlace,
    SpaceCubit cubit,
  ) {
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
                src: parkingPlace.images?.isNotEmpty == true
                    ? parkingPlace.images?.first ?? ''
                    : Constants.sampleImage,
                width: 80,
                height: 80,
                borderRadius: 80,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.ev_station, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        CommonText(
                          text: "${AppString.charger_type}: ${parkingPlace.chargerType}",
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                    4.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: .start,
                      children: [
                        const Icon(Icons.location_on, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: CommonText(
                            text: parkingPlace.locationAddress ?? '',
                            maxLines: 3,
                            textAlign: TextAlign.left,
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1F5FE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CommonText(
                  text: price,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              if (state.selectedTab == MyBookingSpaceStatus.PENDING)
                CommonText(
                  text: state.selectedTab.translate,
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
              if (state.selectedTab != MyBookingSpaceStatus.PENDING)
                Row(
                  children: [
                    CommonText(
                      text: state.selectedTab == MyBookingSpaceStatus.ACTIVE
                          ? MyBookingSpaceStatus.ACTIVE.translate
                          : MyBookingSpaceStatus.DISABLED.translate,
                      style: TextStyle(
                        color: state.selectedTab == MyBookingSpaceStatus.ACTIVE
                            ? Colors.green
                            : Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Transform.scale(
                      scale: 0.7,
                      child: Switch(
                        value: parkingPlace.isActive ?? false,
                        onChanged: (val) {
                          cubit.updateSpaceStatus(index, parkingPlace);
                        },
                        inactiveThumbColor: AppColor.outlineColor,
                        activeThumbColor: AppColor.secondary,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
