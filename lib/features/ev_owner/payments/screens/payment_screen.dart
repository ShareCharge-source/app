/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 17:10:42
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';
import 'package:mygarage/features/ev_owner/payments/cubit/ev_payment_cubit.dart';
import 'package:mygarage/features/ev_owner/payments/widgets/balance_card_widget.dart';
import 'package:mygarage/features/ev_owner/payments/widgets/spending_tile_widget.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(
        title: AppString.payment,
        disableBack: true,
        hideBack: true,
        actions: [const NotificationIconWidget()],
      ),
      body: CubitScope(
        create: () => EvPaymentCubit()..fetch(page: 1),
        builder: (context, cubit, state) {
          return Padding(
            padding: Constants.bodyPadding,
            child: SmartListLoader(
              itemCount: state.history.length,
              isLoading: state.isLoding,
              onRefresh: () {
                cubit.fetch(isRefresh: true);
              },
              onLoadMore: (page) {
                cubit.fetch(page: page);
              },
              appbar: BalanceCardWidget(balance: state.totalSpent),
              itemBuilder: (context, index) {
                final item = state.history[index];
                return SpendingTileWidget(
                  time: item.transactionDate?.time ?? '',
                  date: item.transactionDate?.toLocal().date ?? '',
                  amount: item.totalAmount?.toDouble() ?? 0.0,
                  spaceName: item.bookingParkingPlaceId?.parkingPlaceId?.name ?? '',
                  currencySymbol: '€',
                  address: item.bookingParkingPlaceId?.parkingPlaceId?.locationAddress ?? '',
                );
              },
            ),
          );
        },
      ),
    );
  }
}
