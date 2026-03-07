/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 13:02:16
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';

class PaymentState extends Equatable {
  final bool isLoading;
  const PaymentState({this.isLoading = false});

  PaymentState copyWith({bool? isLoading}) {
    return PaymentState(isLoading: isLoading ?? this.isLoading);
  }

  @override
  List<Object?> get props => [isLoading];
}
