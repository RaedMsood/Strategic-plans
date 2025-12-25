import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/helpers/exit_from_the_app.dart';
import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/buttons/default_button.dart';
import 'log_in_page.dart';

class UserTypeSelectionPage extends StatelessWidget {
  const UserTypeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ExitFromAppWidget(
      child: Scaffold(
        backgroundColor: Color(0xfff8f8f8),
        appBar: AppBar(toolbarHeight: 10, automaticallyImplyLeading: false),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(AppImages.university2),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  children: [
                    AutoSizeTextWidget(
                      text: "قم بتحديد طريقة استخدامك لتطبيق",
                      colorText: Colors.black87,
                    ),
                    34.h.verticalSpace,
                    DefaultButtonWidget(
                      text: "طالب",
                      background: Colors.white,
                      textColor: AppColors.primaryColor,
                      border: Border.all(color: AppColors.primaryColor),
                      onPressed: () {
                        navigateTo(context, LogInPage(userType: 1));
                      },
                    ),
                    20.h.verticalSpace,
                    DefaultButtonWidget(
                      text: "موظف",
                      onPressed: () {
                        navigateTo(context, LogInPage(userType: 2));
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
