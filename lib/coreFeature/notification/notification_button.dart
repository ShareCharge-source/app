/*
 * @Author: Km Muzahid
 * @Date: 2026-01-12 17:24:24
 * @Email: km.muzahid@gmail.com
 */
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/bloc/cubit_scope_value.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/coreFeature/notification/cubit/notification_cubit.dart';

class NotificationIconWidget extends StatelessWidget {
  const NotificationIconWidget({super.key, this.size, this.margin, this.boxShadow});
  final double? size;
  final EdgeInsets? margin;
  final BoxShadow? boxShadow;


  @override
  Widget build(BuildContext context) {
    return CubitScopeValue(
      cubit: context.read<NotificationCubit>(),
      builder: (context, cubit, state) {
        return GestureDetector(
          onTap: () {
            appRouter.push(const NotificationRoute());
          },
          child: Container(
            margin: margin,
            height: size,
            padding: EdgeInsets.only(
              left: 8,
              top: 8,
              bottom: 8,
              right: state.unreadCount > 0 && state.unreadCount < 10
                  ? 10
                  : state.unreadCount > 10
                  ? 20
                  : 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [?boxShadow],
            ),
            child: state.unreadCount > 0
                ? Badge(
                    label: Text(state.unreadCount.toString()),
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                    child: Icon(Icons.notifications_outlined, color: AppColor.primary),
                  )
                : Icon(Icons.notifications_outlined, color: AppColor.primary),
          ),
        );
      },
    );
  }
}
