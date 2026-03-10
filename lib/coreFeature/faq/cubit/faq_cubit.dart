import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/coreFeature/faq/cubit/faq_state.dart';
import 'package:mygarage/coreFeature/faq/model/faq_model.dart';

class FaqCubit extends SafeCubit<FaqState> {
  FaqCubit() : super(const FaqState());
  CancelToken? cancelToken;

  Future<void> getFaqs({int page = 1, bool isRefresh = false}) async {
    if (isRefresh) {
      cancelToken?.cancel();
      cancelToken = CancelToken();
      emit(state.copyWith(isLoading: false));
    } else {
      if (state.isLoading) return;
      emit(state.copyWith(isLoading: true));
    }

    final result = await DioService.instance.request(
      input: RequestInput(
        cancelToken: cancelToken,
        endpoint: ApiEndPoint.instance.faq,
        queryParams: {'limit': 10, 'page': page},
        method: .GET,
      ),
      responseBuilder: (data) =>
          List<FaqModel>.from(data.map((x) => FaqModel.fromJson(x))).toList(),
    );
    emit(state.copyWith(faqList: result.data, isLoading: false));
  }
}
