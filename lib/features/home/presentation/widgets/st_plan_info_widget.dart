import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/extension/string.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/read_more_text_widget.dart';
import '../../data/model/strategic_plan_model.dart';
import 'general_container_for_details_widget.dart';

class StrategicPlanInfoWidget extends StatelessWidget {
  final StrategicPlanModel data;

  const StrategicPlanInfoWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GeneralContainerForDetailsWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6.h,
        children: [
          AutoSizeTextWidget(text: data.planName ?? '', fontSize: 12.6.sp),
          Row(
            children: [
              AutoSizeTextWidget(
                text: 'تاريخ بداية التنفيذ: ',
                fontSize: 10.6.sp,
                colorText: AppColors.greyColor,
              ),
              Flexible(
                child: AutoSizeTextWidget(
                  text: formatDate(data.startDate),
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
                  text: formatDate(data.endDate),
                  fontSize: 10.6.sp,
                  colorText: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          if ((data.description ?? '').isNotEmpty) ...[
            const SizedBox(),
            ReadMoreTextWidget(text: data.description!),
          ],
        ],
      ),
    );
  }
}
