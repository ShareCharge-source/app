/*
 * @Author: Km Muzahid
 * @Date: 2026-02-09 13:53:11
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/gen/assets.gen.dart';

@RoutePage()
class AddNewSpaceScreen extends StatelessWidget {
  const AddNewSpaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(title: "Add New Space"),
      body: Padding(
        padding: Constants.bodyPadding,
        child: FormBuilder(
          entity: null,
          builder: (context, formState, child) {
            return Column(
              children: [
                20.height,
                CommonText(text: AppString.parking_space_name, fontSize: 16).start,
                4.height,
                CommonTextField(
                  validationType: ValidationType.validateRequired,
                  hintText: AppString.parking_space_name,
                ),
                10.height,
                CommonText(text: AppString.location_details, fontSize: 16).start,
                4.height,
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      CommonImage(
                        src: Assets.images.placeMap.path,
                        width: double.infinity,
                        height: 120,
                        borderRadiusCustom: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      8.height,
                      const CommonText(
                        preffix: Icon(Icons.location_on, color: Colors.grey),
                        text: "123 Main St, Anytown, USA",
                        fontSize: 14,
                        isDescription: true,
                      ).start,
                      10.height,
                    ],
                  ),
                ),
                10.height,
                Row(
                  children: [
                    CommonText(text: AppString.availability_pricing, fontSize: 16),
                    const Spacer(),
                    CommonText(text: "Available", textColor: AppColor.secondary, fontSize: 16),
                    Transform.scale(
                      scale: .7,
                      child: Switch(
                        value: true,
                        activeThumbColor: AppColor.secondary,
                        onChanged: (value) {},
                      ),
                    ),
                  ],
                ),
                8.height,
                Row(
                  children: [
                    Expanded(
                      child: _buildContainer(
                        title: AppString.price_per_hour,
                        child: CommonTextField(
                          validationType: ValidationType.validateNumber,
                          hintText: AppString.price_per_hour,
                        ),
                      ),
                    ),
                    10.width,
                    Expanded(
                      child: _buildContainer(
                        title: AppString.charger_type,
                        child: CommonDropDown(
                          hint: AppString.charger_type,
                          items: ChargerType.values,
                          onChanged: (value) {},
                          textStyle: const TextStyle(fontSize: 14, color: Colors.black),
                          nameBuilder: (value) {
                            return value.displayName;
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                10.height,
                Row(
                  children: [
                    CommonText(text: AppString.space_images, fontSize: 16).start,
                    const Spacer(),
                    CommonText(
                      text: AppString.max_5_photos,
                      textColor: AppColor.textGray,
                      fontSize: 16,
                    ),
                  ],
                ),
                10.height,
                CommonMultiImagePickerFormField(isMulti: true, limit: 5),
                25.height,
                CommonButton(buttonWidth: double.infinity, titleText: AppString.add, onTap: () {}),
                80.height,
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContainer({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: AppColor.textGray.withValues(alpha: .2), width: 1.5),
      ),
      child: Column(
        children: [
          CommonText(text: title, fontSize: 16, textColor: AppColor.textGray).start,
          4.height,
          child,
        ],
      ),
    );
  }
}
