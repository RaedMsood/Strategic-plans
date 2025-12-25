import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/extension/string.dart';
import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/buttons/default_button.dart';
import '../../../../core/widgets/online_images_widget.dart';
import '../../../../core/widgets/read_more_text_widget.dart';
import '../../../../core/widgets/show_modal_bottom_sheet_widget.dart';
import '../../data/model/strategic_plan_model.dart';
import '../pages/comments_page.dart';
import '../pages/strategic_plan_details_page.dart';

class PlanCardWidget extends StatelessWidget {
  final StrategicPlanModel data;

  const PlanCardWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navigateTo(context, StrategicPlanDetailsPage(planId: data.id));
      },
      child: Container(
        color: Colors.white,
        margin: EdgeInsets.only(top: 4.h),
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.h,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.h,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8.w,
                    children: [
                      Container(
                        height: 30.h,
                        width: 30.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage(AppImages.university),
                          ),
                        ),
                      ),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4.h,
                          children: [
                            AutoSizeTextWidget(
                              text: "جامعة الرازي Al-Razi University",
                              fontSize: 12.sp,
                            ),
                            Row(
                              spacing: 4.w,
                              children: [
                                SvgPicture.asset(
                                  AppIcons.clock,
                                  height: 14.h,
                                  color: AppColors.greyColor,
                                ),
                                AutoSizeTextWidget(
                                  text: formatDate(data.createdAt),
                                  fontSize: 10.sp,
                                  colorText: AppColors.greyColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  AutoSizeTextWidget(
                    text: data.planName ?? '',
                    colorText: AppColors.primaryColor,
                    fontSize: 11.8.sp,
                  ),
                  if (data.description != null)
                    ReadMoreTextWidget(text: data.description ?? ''),
                ],
              ),
            ),
            if (data.mainImage != null)
              OnlineImagesWidget(
                imageUrl: data.mainImage ?? '',
                size: Size(double.infinity, 240.h),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: DefaultButtonWidget(
                  text: "إضافة تعليق",
                  background: AppColors.primarySwatch.shade50,
                  height: 26.h,
                  width: 90.w,
                  textSize: 8.8.sp,
                  borderRadius: 8.r,
                  textColor: AppColors.primaryColor,
                  onPressed: () {
                    showTitledBottomSheet(
                      context: context,
                      title: "التعليقات",
                      page: CommentsPage(planId: data.id),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
