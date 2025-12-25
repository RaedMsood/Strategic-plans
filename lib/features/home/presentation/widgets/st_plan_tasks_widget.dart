import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/extension/string.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/read_more_text_widget.dart';
import '../../data/model/tasks_for_plan_details_model.dart';
import 'general_container_for_details_widget.dart';

class StrategicPlanTasksWidget extends StatelessWidget {
  final List<TasksForPlanDetailsModel> tasks;

  const StrategicPlanTasksWidget({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return GeneralContainerForDetailsWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8.h,
        children: [
          AutoSizeTextWidget(text: 'المهام', fontSize: 13.sp),

          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              return Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.greySwatch.shade50,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6.h,
                  children: [
                    AutoSizeTextWidget(
                      text: task.goalName ?? '',
                      fontSize: 11.8.sp,
                    ),
                    Row(
                      children: [
                        AutoSizeTextWidget(
                          text: 'تاريخ بداية التنفيذ: ',
                          fontSize: 10.6.sp,
                          colorText: AppColors.greyColor,
                        ),
                        Flexible(
                          child: AutoSizeTextWidget(
                            text: formatDate(task.startDate),
                            fontSize: 10.6.sp,
                            colorText: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        AutoSizeTextWidget(
                          text: 'تاريخ نهاية التنفيذ: ',
                          fontSize: 10.6.sp,
                          colorText: AppColors.greyColor,
                        ),
                        Flexible(
                          child: AutoSizeTextWidget(
                            text: formatDate(task.endDate),
                            fontSize: 10.6.sp,
                            colorText: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    if ((task.description ?? '').isNotEmpty) ...[
                      const SizedBox(),
                      ReadMoreTextWidget(text: task.description ?? ''),
                    ],
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
