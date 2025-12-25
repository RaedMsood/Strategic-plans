import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:strategic_plans/core/theme/app_colors.dart';
import '../../features/notifications/presentation/widget/notifications_button_widget.dart';
import 'auto_size_text_widget.dart';
class MainAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? fromHeight;

  const MainAppBarWidget({
    super.key,
    required this.title,
    this.fontWeight,
    this.fontSize,
    this.fromHeight,
  });

  @override
  Size get preferredSize => Size.fromHeight(fromHeight ?? 58.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor:  Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 0.0,
      titleSpacing: 12.w,
      toolbarHeight: fromHeight ?? 52.h,
      title: AutoSizeTextWidget(
        text: title.toString(),
        fontSize: fontSize ?? 16.sp,
        fontWeight: fontWeight ?? FontWeight.w600,
        colorText: AppColors.primaryColor,
      ),
      actions: const [NotificationsButtonWidget()],

    );
  }
}
