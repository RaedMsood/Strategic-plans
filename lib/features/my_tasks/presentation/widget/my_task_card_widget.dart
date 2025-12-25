import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/extension/string.dart';
import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/read_more_text_widget.dart';
import '../../data/model/my_tasks_data.dart';
import '../pages/my_task_details_page.dart';
import 'tasks_status_widget.dart';

class MyTaskCardWidget extends StatelessWidget {
  final MyTasksData data;

  const MyTaskCardWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navigateTo(context, MyBookingDetailsPage(taskId: data.id));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w).copyWith(top: 12.h),
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.sp),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5.h,
          children: [
            Row(
              spacing: 6.w,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AutoSizeTextWidget(
                  text: data.goalName.toString(),
                  fontSize: 11.4.sp,
                ),
                TasksStatusWidget(status: data.statusName.toString()),
              ],
            ),
            AutoSizeTextWidget(
              text: "القسم: ${data.department.toString()}",
              fontSize: 9.sp,
              colorText: AppColors.greyColor,
            ),
            AutoSizeTextWidget(
              text:
                  "تاريخ بداية التنفيذ: ${formatDate(data.startDate)}  -  تاريخ نهاية التنفيذ: ${formatDate(data.endDate)}",
              fontSize: 9.6.sp,
              colorText: AppColors.greyColor,
            ),
            0.h.verticalSpace,
            Divider(thickness: 0.5, color: Color(0xffF0F0F0), height: 4.h),
            ReadMoreTextWidget(
              style: TextStyle(
                fontSize: 10.6.sp,
                height: 1.18.h,
                fontWeight: FontWeight.w400,
                color: AppColors.greyColor,
                fontFamily: 'ReadexPro',
              ),
              text: data.description.toString(),
            ),
          ],
        ),
      ),
    );
  }
}
