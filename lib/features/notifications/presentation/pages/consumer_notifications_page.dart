import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:strategic_plans/core/widgets/auto_size_text_widget.dart';
import '../../../../core/state/check_state_in_get_api_data_widget.dart';
import '../../../../core/widgets/secondary_app_bar_widget.dart';
import '../riverpod/notifications_riverpod.dart';
import '../widget/list_of_notifications_widget.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final state = ref.watch(notificationProvider);
    return Scaffold(
      appBar: SecondaryAppBarWidget(title: "الأشعارات"),
      body: SafeArea(
        top: false,
        child: CheckStateInGetApiDataWidget(
          state: state,
          refresh: () {
            ref.invalidate(notificationProvider);
          },
          widgetOfData: state.data.isEmpty
              ? Center(
                  child: AutoSizeTextWidget(text: "فارغة", fontSize: 18.sp),
                )
              : ListOfNotificationsWidget(getNotifications: state.data),
        ),
      ),
    );
  }
}
