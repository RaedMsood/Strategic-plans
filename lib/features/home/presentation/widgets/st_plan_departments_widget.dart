import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../data/model/strategic_plan_model.dart';
import 'general_container_for_details_widget.dart';

class StrategicPlanDepartmentsWidget extends StatelessWidget {
  final List<DepartmentModel> departments;

  const StrategicPlanDepartmentsWidget({super.key, required this.departments});

  @override
  Widget build(BuildContext context) {
    return GeneralContainerForDetailsWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8.h,
        children: [
          AutoSizeTextWidget(text: 'الأقسام', fontSize: 13.sp),
          
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: departments.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: AutoSizeTextWidget(
                  text: '* ${departments[index].name ?? ''}',
                  fontSize: 11.sp,
                  colorText: AppColors.greyColor,
                  maxLines: 2,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
