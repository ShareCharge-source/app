/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 14:50:47
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/utils/core_screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/features/custom_google_map/cubit/map_cubit/map_cubit.dart';
import 'package:mygarage/features/custom_google_map/widgets/custom_google_map.dart';

@RoutePage()
class CustomMapScreen extends StatelessWidget {
  const CustomMapScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => MapCubit(),
    child: LayoutBuilder(
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppString.select_location, style: TextStyle(color: AppColor.white)),
            leading: IconButton(
              onPressed: () {
                appRouter.pop(context.read<MapCubit>().state.starting);
              },
              icon: Icon(Icons.arrow_back_ios_new, color: AppColor.white),
            ),
            backgroundColor: AppColor.primary,
            actions: [
              TextButton(
                onPressed: () {
                  appRouter.pop(context.read<MapCubit>().state.starting);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black45),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 3, bottom: 3),
                  child: Text(
                    AppString.done,
                    style: TextStyle(color: AppColor.white, fontSize: 16.sp),
                  ),
                ),
              ),
            ],
          ),
          body: CustomGoogleMap(widgets: (contex, state) => []),
        );
      }
    ),
  );

  
}
