import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../data/model/strategic_plan_model.dart';
import '../pages/pdf_viewer_page.dart';
import 'general_container_for_details_widget.dart';

class StrategicPlanAttachmentsWidget extends StatelessWidget {
  final List<AttachmentModel> attachments;

  const StrategicPlanAttachmentsWidget({super.key, required this.attachments});

  @override
  Widget build(BuildContext context) {
    if (attachments.isEmpty) {
      return const SizedBox();
    }

    return GeneralContainerForDetailsWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8.h,
        children: [
          AutoSizeTextWidget(text: 'المرفقات', fontSize: 13.sp),

          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: attachments.length,
            itemBuilder: (context, index) {
              final file = attachments[index];

              return InkWell(
                onTap: () {
                  navigateTo(
                    context,
                    PdfViewerPage(
                      title: file.fileName ?? 'ملف PDF',
                      url: file.url ?? '',
                    ),
                  );
                  print(file.url);
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  margin: EdgeInsets.only(bottom: 8.h),
                  decoration: BoxDecoration(
                    color: AppColors.greySwatch.shade50,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.picture_as_pdf,
                        color: Colors.red,
                        size: 22.sp,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: AutoSizeTextWidget(
                          text: file.fileName ?? '',
                          fontSize: 11.sp,
                          maxLines: 2,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.chevron_right, color: AppColors.primaryColor),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
