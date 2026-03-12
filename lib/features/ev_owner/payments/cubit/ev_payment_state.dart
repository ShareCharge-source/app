import 'package:equatable/equatable.dart';
import 'package:mygarage/features/ev_owner/payments/model/spend_history_model.dart';

class EvPaymentState extends Equatable {
  final List<SpendHistoryModel> history;
  final bool isLoding;
  final double totalSpent;

  const EvPaymentState({this.history = const [], this.isLoding = false, this.totalSpent = 0});

  EvPaymentState copyWith({List<SpendHistoryModel>? history, bool? isLoding, double? totalSpent}) {
    return EvPaymentState(
      history: history ?? this.history,
      isLoding: isLoding ?? this.isLoding,
      totalSpent: totalSpent ?? this.totalSpent,
    );
  }

  @override
  List<Object?> get props => [history, isLoding, totalSpent];
}
