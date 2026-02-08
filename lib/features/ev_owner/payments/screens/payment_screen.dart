/*
 * @Author: Km Muzahid
 * @Date: 2026-02-07 17:10:42
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';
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
      body: Padding(
        padding: Constants.bodyPadding,
        child: SmartListLoader(
          itemCount: 20 + 1,
          appbar: const BalanceCardWidget(balance: 1000),
          itemBuilder: (context, index) {
            if (index == 0) {
              return CommonText(
                left: 10,
                text: AppString.spending_history,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              );
            }
            return const SpendingTileWidget(
              time: '10:30 AM',
              date: '2022-01-01',
              amount: 100,
              currencySymbol: '€',
              address: '123 Main St',
            );
          },
        ),
      ),
    );
  }
}
