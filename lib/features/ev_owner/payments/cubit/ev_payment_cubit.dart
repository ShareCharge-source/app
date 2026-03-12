import 'package:core_kit/network/dio_service.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/features/ev_owner/payments/cubit/ev_payment_state.dart';
import 'package:mygarage/features/ev_owner/payments/model/spend_history_model.dart';

class EvPaymentCubit extends SafeCubit<EvPaymentState> {
  EvPaymentCubit() : super(const EvPaymentState());

  Future<void> fetch({bool isRefresh = false, int page = 1}) async {
    if (isRefresh) {
      emit(state.copyWith(isLoding: false, history: []));
    }
    if (state.isLoding) return;
    emit(state.copyWith(isLoding: true));
    final result = await DioService.instance.request<dynamic>(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.spentHistory,
        method: .GET,
        queryParams: {'page': page, 'limit': 10},
      ),
      responseBuilder: (data) => data,
    );

    if (result.isSuccess && result.data != null) {
      final data = result.data;
      final history = (data['data'] as List<dynamic>)
          .map((e) => SpendHistoryModel.fromJson(e))
          .toList();
      final totalSpent = data['totalSpent']?.toDouble() ?? 0;
      emit(
        state.copyWith(
          isLoding: false,
          history: [...state.history, ...history],
          totalSpent: totalSpent,
        ),
      );
    } else {
      emit(state.copyWith(isLoding: false));
    }
  }
}
