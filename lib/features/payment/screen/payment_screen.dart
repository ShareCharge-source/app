/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 13:44:28
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/features/payment/cubit/payment_cubit.dart';

@RoutePage()
class ActivePaymentScreen extends StatelessWidget {
  const ActivePaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope(
      create: () => PaymentCubit(authCubit: context.read())..activeStripe(),
      builder: (context, cubi, state) {
        return Scaffold(
          appBar: AppBarSimple(title: ''),
          body: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
