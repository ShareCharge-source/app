/*
 * @Author: Km Muzahid
 * @Date: 2026-01-17 11:10:37
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/coreFeature/notification/cubit/notification_state.dart';
import 'package:mygarage/coreFeature/notification/model/notification_model.dart';

class NotificationCubit extends SafeCubit<NotificationState> {
  NotificationCubit() : super(const NotificationState());

  Future<void> init() async {
    fetch(); 
  }

  void reset() {
    emit(const NotificationState());
  }

  Future<void> addNotification(NotificationModel notification) async {
    if (appRouter.current.route.name == NotificationRoute.name) {
      emit(state.copyWith(notifications: [...state.notifications, notification]));
    } else {
      emit(state.copyWith(unreadCount: state.unreadCount + 1));
    }
  }

  Future<void> getUnreadCount() async {
    final result = await DioService.instance.request<int>(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.notification,
        method: .GET,
        queryParams: {'page': 1, 'limit': 1},
      ),
      responseBuilder: (data) => data['unReadCount']?.toInt() ?? 0,
    );
    emit(state.copyWith(unreadCount: result.data ?? 0, notifications: []));
  }

  Future<void> fetch({bool isRefresh = false, int page = 1}) async {
    emit(state.copyWith(isLoading: true)); 

    final result = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.notification,
        method: .GET,
        queryParams: {'page': page, 'limit': 10},
      ),
      responseBuilder: (data) =>
          List<dynamic>.from(data['result']).map((e) => NotificationModel.fromJson(e)).toList(),
    );

    emit(
      state.copyWith(
        isLoading: false,
        notifications: [...state.notifications, ...result.data ?? []],
      ),
    );
  }

  Future<void> markAsSingleRead(String id, int index) async {
    emit(state.copyWith(isLoading: true));
    final result = await DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.notificationRead,
        method: .PATCH,
        pathParams: [id], 
      ),
      responseBuilder: (data) => data,
    );
    emit(state.copyWith(isLoading: false));
    if (result.isSuccess) {
      final newList = List<NotificationModel>.from(state.notifications);
      final newModel = newList[index].copyWith(isRead: true);
      newList[index] = newModel;
      emit(state.copyWith(notifications: newList));
    }
  }

  Future<void> markAsAllRead() async {
    emit(state.copyWith(isLoading: true));
    final result = await DioService.instance.request(
      input: RequestInput(endpoint: ApiEndPoint.instance.notificationAllRead, method: .POST, 
      ),
      responseBuilder: (data) => data,
    );
    emit(state.copyWith(isLoading: false));
    if (result.isSuccess) {
      final newList = List<NotificationModel>.from(state.notifications);
      final newModel = newList.map((e) => e.copyWith(isRead: true)).toList();
      emit(state.copyWith(notifications: newModel));
    }
  }
}
