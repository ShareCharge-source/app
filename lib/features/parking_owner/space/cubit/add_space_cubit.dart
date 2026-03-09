/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 15:57:34
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/features/custom_google_map/model/place_details.dart';
import 'package:mygarage/features/parking_owner/space/cubit/add_space_state.dart';
import 'package:mygarage/features/parking_owner/space/entity/add_space_entity.dart';

class AddSpaceCubit extends SafeCubit<AddSpaceState> {
  AddSpaceCubit() : super(const AddSpaceState());

  Future<void> onAddreesChanged(PlaceDetails? placeDetails) async {
    emit(state.copyWith(selectedAddress: placeDetails));
  }

  Future<void> onAvailablityChange() async {
    emit(state.copyWith(isAvailable: !state.isAvailable));
  }

  Future<void> onFormSubmit(AddSpaceEntity entity) async {
    if (state.selectedAddress == null) {
      showSnackBar(AppString.please_select_a_location, type: SnackBarType.error);
      return;
    }

    if (entity.images?.isEmpty ?? true) {
      showSnackBar(AppString.please_select_at_least_one_image, type: SnackBarType.error);
      return;
    }
    emit(state.copyWith(isLoading: true));
    final result = await DioService.instance.request(
      showMessage: true,
      input: RequestInput(
        endpoint: ApiEndPoint.instance.createSpace,
        method: .POST,
        files: {'images': entity.images},
        formFields: {
          'name': entity.name,
          'locationAddress': state.selectedAddress?.address,
          'price': entity.price,
          'chargerType': entity.chargerType?.name.toLowerCase(),
          'latitude': state.selectedAddress?.coordinate.latitude,
          'longitude': state.selectedAddress?.coordinate.longitude,
          'isActive': state.isAvailable,
        },
      ),
      responseBuilder: (data) => data,
    );
    emit(state.copyWith(isLoading: false));

    if (result.isSuccess) {
      appRouter.pop();
    }
  }
}
