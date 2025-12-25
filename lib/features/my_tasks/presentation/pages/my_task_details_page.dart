import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/state/check_state_in_get_api_data_widget.dart';
import '../../../../core/state/check_state_in_post_api_data_widget.dart';
import '../../../../core/state/state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/buttons/default_button.dart';
import '../../../../core/widgets/secondary_app_bar_widget.dart';
import '../../../home/data/model/strategic_plan_model.dart';
import '../riverpod/my_tasks_riverpod.dart';
import '../widget/confrim_task_card_widget.dart';
import '../widget/plan_card_for_my_task_details_widget.dart';
import '../widget/section_card_in_details_widget.dart';
import '../widget/task_data_card_widget.dart';

class MyBookingDetailsPage extends ConsumerStatefulWidget {
  final int taskId;

  const MyBookingDetailsPage({super.key, required this.taskId});

  @override
  ConsumerState<MyBookingDetailsPage> createState() =>
      _MyBookingDetailsPageState();
}

class _MyBookingDetailsPageState extends ConsumerState<MyBookingDetailsPage> {
  num? _currentProgress;
  bool _userChangedProgress = false;

  @override
  Widget build(BuildContext context) {
    var state = ref.watch(myTaskDetailsProvider(widget.taskId));
    var updateTaskState = ref.watch(updateTaskCompletionProvider);

    return Scaffold(
      appBar: SecondaryAppBarWidget(title: "تفاصيل المهمة", fromHeight: 50.h),
      body: SafeArea(
        top: false,
        child: CheckStateInGetApiDataWidget(
          state: state,
          refresh: () {
            ref.invalidate(myTaskDetailsProvider(widget.taskId));
          },
          widgetOfData: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            child: Column(
              children: [
                PlanCardForMyTaskDetailsWidget(
                  planData: state.data.plan ?? StrategicPlanModel.empty(),
                ),
                ConfrimTaskCardWidget(
                  taskId: state.data.id.toString(),
                  taskDateString: state.data.createdAt.toString(),
                  status: state.data.statusName ?? '',
                ),
                8.h.verticalSpace,
                TaskDataCardWidget(data: state.data),
                8.h.verticalSpace,
                if (state.data.statusId == 1) ...[
                  18.h.verticalSpace,
                  CheckStateInPostApiDataWidget(
                    state: updateTaskState,
                    messageSuccess: "تم بدء تنفيذ المهمة بنجاح",
                    functionSuccess: () {
                      ref.invalidate(getTasksProvider(0)); // الكل
                      ref.invalidate(getTasksProvider(1)); // قيد الانتظار
                      ref.invalidate(getTasksProvider(2)); // قيد التنفيذ
                      Navigator.of(context).pop();
                    },
                    bottonWidget: DefaultButtonWidget(
                      text: "بدء تنفيذ المهمة",
                      textSize: 11.6.sp,
                      isLoading: updateTaskState.stateData == States.loading,
                      onPressed: () {
                        ref
                            .read(updateTaskCompletionProvider.notifier)
                            .updateTaskCompletion(
                              taskId: widget.taskId,
                              statusId: 2,
                              completionRate: 0.0,
                            );
                      },
                    ),
                  ),
                ],
                if (state.data.statusId == 2) ...[
                  SectionCardInDetailsWidget(
                    title: "نسبة الإنجاز",
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: AppColors.primaryColor,
                            inactiveTrackColor: AppColors.greySwatch.shade100,
                            thumbColor: Colors.white,
                            valueIndicatorColor: AppColors.primaryColor,
                          ),
                          child: Slider(
                            value:
                                (_userChangedProgress
                                        ? _currentProgress
                                        : state.data.progress)!
                                    .toDouble(),
                            min: 0,
                            max: 100,
                            divisions: 100,
                            label:
                                "${(_userChangedProgress ? _currentProgress! : state.data.progress).toInt()}%",
                            onChanged: (value) {
                              if (value < state.data.progress) return;
                              setState(() {
                                _userChangedProgress = true;
                                _currentProgress = value;
                              });
                            },
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            "${(_userChangedProgress ? _currentProgress! : state.data.progress).toInt()} %",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        12.h.verticalSpace,
                        CheckStateInPostApiDataWidget(
                          state: updateTaskState,
                          messageSuccess: "تم حفظ نسبة الانجاز بنجاح",
                          functionSuccess: () {
                            if (_currentProgress!.toInt() == 100) {
                              ref.invalidate(getTasksProvider(0));
                              ref.invalidate(getTasksProvider(2));
                              ref.invalidate(getTasksProvider(3));
                              Navigator.of(context).pop();
                            }
                          },
                          bottonWidget: DefaultButtonWidget(
                            text: "حفظ نسبة الانجاز",
                            textSize: 11.6.sp,
                            isLoading:
                                updateTaskState.stateData == States.loading,
                            onPressed: () {
                              ref
                                  .read(updateTaskCompletionProvider.notifier)
                                  .updateTaskCompletion(
                                    taskId: widget.taskId,
                                    statusId: _currentProgress!.toInt() == 100
                                        ? 3
                                        : state.data.statusId!,
                                    completionRate: _currentProgress!
                                        .toDouble(),
                                  );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
