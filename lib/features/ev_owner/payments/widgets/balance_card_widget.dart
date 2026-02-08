import 'package:flutter/material.dart';
import 'package:mygarage/constant/app_string.dart';

class BalanceCardWidget extends StatelessWidget {
  final double balance;
  final String currencySymbol;

  const BalanceCardWidget({super.key, required this.balance, this.currencySymbol = '€'});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40), 
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9), // Light green background
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Text(
            AppString.spend_amount,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B5E20), // Dark green text
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$currencySymbol${balance.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Color(0xFF212121),
            ),
          ),
        ],
      ),
    );
  }
}
