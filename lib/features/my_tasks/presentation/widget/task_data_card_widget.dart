import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/extension/string.dart';
import '../../data/model/my_tasks_data.dart';
import 'info_task_in_details_widget.dart';
import 'section_card_in_details_widget.dart';

class TaskDataCardWidget extends StatelessWidget {
  final MyTasksData data;


  const TaskDataCardWidget({
    super.key,
    required this.data
  });

  @override
  Widget build(BuildContext context) {
    return SectionCardInDetailsWidget(
      title: "تفاصيل المهمة",
      child: Column(
        children: [
          2.verticalSpace,
          SizedBox(height: 9.h),
          InfoTaskInDetailsWidget(
            icon: AppIcons.people,
            text: data.userName.toString(),
            title: "أسم الموضف",
          ),
          SizedBox(height: 9.h),
          InfoTaskInDetailsWidget(
            icon: AppIcons.about,
            text: data.department.toString(),
            title: "القسم",
          ),
          SizedBox(height: 9.h),
          InfoTaskInDetailsWidget(
            icon: AppIcons.date,
            title: "تاريخ بداية التنفيذ",
            text: formatDate(data.startDate),
          ),
          SizedBox(height: 9.h),
          InfoTaskInDetailsWidget(
            icon: AppIcons.date,
            title: "تاريخ نهاية التنفيذ",
            text: formatDate(data.endDate),
          ),
        ],
      ),
    );
  }
}
