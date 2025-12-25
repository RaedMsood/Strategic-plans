import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'info_item_in_confrim_task_card_widget.dart';
import 'section_card_in_details_widget.dart';
import 'status_badge_in_details_widget.dart';

class ConfrimTaskCardWidget extends StatelessWidget {
  final String taskId;
  final String taskDateString;
  final String status;

  const ConfrimTaskCardWidget({
    super.key,
    required this.taskId,
    required this.taskDateString,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCardInDetailsWidget(
      title: "بيانات المهمة",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoItemInConfrimTaskCardWidget(
            title: "رقم المهمة",
            icon: Icons.copy,
            text: taskId,
            onTap: () {
              Clipboard.setData(ClipboardData(text: taskId));
              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text("تم النسخ")),
              );
            },
          ),
          10.verticalSpace,
          InfoItemInConfrimTaskCardWidget(
            title: "تاريخ المهمة",
            text: taskDateString,
          ),
          10.verticalSpace,
          StatusBadgeInDetailsWidget(
            status: status,
          ),
        ],
      ),
    );
  }
}
