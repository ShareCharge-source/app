/*
 * @Author: Km Muzahid
 * @Date: 2026-02-15 10:29:44
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/features/payment/cubit/payment_state.dart';

class PaymentCubit extends SafeCubit<PaymentState> {
  PaymentCubit({required this.authCubit}) : super(const PaymentState());
  final AuthCubit authCubit;

  Future<void> activeStripe() async {
    emit(state.copyWith(isLoading: true));
    final successUrl = await DioService.instance.request<String>(
      input: RequestInput(endpoint: ApiEndPoint.instance.createStripeAccount, method: .POST),
      responseBuilder: (data) => data['url'],
    );
    emit(state.copyWith(isLoading: false));
    if (successUrl.isSuccess && successUrl.data != null) {
      appRouter.replace(
        PaymentWebView(
          title: AppString.activate_stripe,
          checkoutUrl: successUrl.data!,
          onCancel: () {
            appRouter.pop();
          },
          onSuccess: () {
            authCubit.getProfile();
            appRouter.pop();
          },
        ),
      );
    } else {
      appRouter.pop();
    }
  }
}
