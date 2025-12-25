import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/main_app_bar_widget.dart';
import '../../../../core/widgets/buttons/default_button.dart';
import '../../../../core/widgets/show_modal_bottom_sheet_widget.dart';
import '../../../../services/auth/auth.dart';
import '../widgets/logout_bottom_sheet_widget.dart';
import '../widgets/profile_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Auth();

    return Scaffold(
      appBar: const MainAppBarWidget(title: "حسابي"),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(12.w),
          child: Column(
            children: [
              8.h.verticalSpace,
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40.r,
                      backgroundColor: AppColors.primaryColor.withValues(
                        alpha: 0.15,
                      ),
                      child: Text(
                        auth.name.isNotEmpty ? auth.name[0] : '',
                        style: TextStyle(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    12.h.verticalSpace,
                    AutoSizeTextWidget(
                      text: auth.name,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    4.h.verticalSpace,
                    AutoSizeTextWidget(
                      text: auth.email,
                      fontSize: 13.sp,
                      colorText: Colors.grey[600],
                    ),
                  ],
                ),
              ),
              20.h.verticalSpace,
              ProfileWidget(
                icon: Icons.email_outlined,
                title: "البريد الإلكتروني",
                value: auth.email,
              ),
              if (auth.nationalId.isNotEmpty) ...[
                12.h.verticalSpace,
                ProfileWidget(
                  icon: Icons.email_outlined,
                  title: "الرقم الاكاديمي",
                  value: auth.nationalId,
                ),
              ],
              12.h.verticalSpace,
              ProfileWidget(
                icon: Icons.person_outline,
                title: "نوع المستخدم",
                value: auth.type,
              ),
              32.h.verticalSpace,
              DefaultButtonWidget(
                text: "تسجيل الخروج",
                background: Colors.red,
                onPressed: () async {
                  showModalBottomSheetWidget(
                    context: context,
                    backgroundColor: Colors.transparent,
                    page: LogoutBottomSheetWidget(),
                  );
                },
              ),
              80.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
