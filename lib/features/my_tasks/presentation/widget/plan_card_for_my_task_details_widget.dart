import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/online_images_widget.dart';
import '../../../../core/widgets/read_more_text_widget.dart';
import '../../../home/data/model/strategic_plan_model.dart';
import '../../../home/presentation/pages/strategic_plan_details_page.dart';

class PlanCardForMyTaskDetailsWidget extends StatelessWidget {
  final StrategicPlanModel planData;

  const PlanCardForMyTaskDetailsWidget({super.key, required this.planData});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navigateTo(context, StrategicPlanDetailsPage(planId: planData.id));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .02),
              blurRadius: 1.r,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            OnlineImagesWidget(
              imageUrl: planData.mainImage.toString(),
              size: Size(88.w, 76.h),
              fit: BoxFit.cover,
              borderRadius: 12.r,
              logoWidth: 28.w,
            ),
            Flexible(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    6.h.verticalSpace,
                    AutoSizeTextWidget(
                      text: planData.planName.toString(),
                      fontSize: 10.6.sp,
                      maxLines: 2,
                    ),
                    6.h.verticalSpace,
                    if (planData.description != null)
                      ReadMoreTextWidget(
                        text: planData.description ?? '',
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
