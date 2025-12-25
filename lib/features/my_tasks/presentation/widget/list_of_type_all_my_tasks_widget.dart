import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:strategic_plans/core/theme/app_colors.dart';
import 'package:strategic_plans/core/widgets/auto_size_text_widget.dart';
import '../../../../core/state/check_state_in_get_api_data_widget.dart';
import '../riverpod/my_tasks_riverpod.dart';
import 'my_task_card_widget.dart';

class ListOfTypeAllMyTasksWidget extends ConsumerStatefulWidget {
  const ListOfTypeAllMyTasksWidget({super.key, required this.statusId});

  final int statusId;

  @override
  ConsumerState<ListOfTypeAllMyTasksWidget> createState() =>
      _ListOfTypeAllMyBookingsWidgetState();
}

class _ListOfTypeAllMyBookingsWidgetState
    extends ConsumerState<ListOfTypeAllMyTasksWidget> {
  @override
  Widget build(BuildContext context) {
    final taskTypeState = ref.watch(getTasksProvider(widget.statusId));
    return CheckStateInGetApiDataWidget(
      state: taskTypeState,
      refresh: () {
        ref.invalidate(getTasksProvider(widget.statusId));
      },
      widgetOfData: RefreshIndicator(
        color: AppColors.primaryColor,
        backgroundColor: Colors.white,
        onRefresh: () async {
          ref.invalidate(getTasksProvider(widget.statusId));
        },
        child: taskTypeState.data.isEmpty
            ? Center(child: AutoSizeTextWidget(text: "فارغة"))
            : ListView.builder(
                padding: EdgeInsets.only(bottom: 120.h),
                itemBuilder: (context, index) =>
                    MyTaskCardWidget(data: taskTypeState.data[index]),
                itemCount: taskTypeState.data.length,
              ),
      ),
    );
  }
}
