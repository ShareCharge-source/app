/*
 * @Author: Km Muzahid
 * @Date: 2026-03-05 12:04:03
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/coreFeature/terms/cubit/policy_state.dart';

class PolicyCubit extends SafeCubit<PolicyState> {
  PolicyCubit() : super(const PolicyState());

  Future<void> getPrivacyPolicy() async {
    final result = await _fetch('privacyPolicy');
    if (result.isSuccess) {
      emit(state.copyWith(privacyPolicy: result.data));
    }
  }

  Future<void> getAboutUs() async {
    final result = await _fetch('aboutUs');
    if (result.isSuccess) {
      emit(state.copyWith(aboutUs: result.data));
    }
  }

  Future<void> getTermsAndConditions() async {
    final result = await _fetch('termsOfService');
    if (result.isSuccess) {
      emit(state.copyWith(termsAndConditions: result.data));
    }
  }

  Future<ResponseState<String?>> _fetch(String key) async {
    return await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.privacyPolicy,
        queryParams: {key: key},
        method: .GET,
      ),
      responseBuilder: (data) => data[key]?.toString(),
    );
  }
}
