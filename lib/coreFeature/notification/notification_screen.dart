/*
 * @Author: Km Muzahid
 * @Date: 2026-01-17 09:48:40
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope_value.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/coreFeature/notification/cubit/notification_cubit.dart';
import 'package:mygarage/coreFeature/notification/widget/notification_item_widget.dart';

@RoutePage()
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScopeValue(
      cubit: context.read<NotificationCubit>()
        ..init()
        ..fetch(),
      builder: (context, cubit, state) {
        return Scaffold(
          appBar: AppBarSimple(
            title: AppString.notifications,
            onBackPress: () {
              cubit.getUnreadCount();
            },
            actions: [
              IconButton(
                onPressed: () {
                  cubit.markAsAllRead();
                },
                icon: const Icon(Icons.checklist_rtl, color: Colors.white),
              ),
            ],
          ),
          body: SmartListLoader(
            itemCount: state.notifications.length,
            isLoading: state.isLoading,
            limit: 10,
            onRefresh: () {
              cubit.fetch(isRefresh: true);
            },
            onLoadMore: (int page) {
              cubit.fetch(page: page);
            },
            itemBuilder: (context, int index) {
              return NotificationItemWidget(
                title: state.notifications[index].title,
                message: state.notifications[index].message,
                time: state.notifications[index].time,
                isUnread: state.notifications[index].isRead,
                onTap: () {
                  cubit.markAsSingleRead(state.notifications[index].id, index);
                },
              );
            },
          ),
        );
      },
    );
  }
}
