import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:strategic_plans/core/helpers/navigateTo.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/state/check_state_in_post_api_data_widget.dart';
import '../../../../../core/state/state.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../../core/widgets/buttons/default_button.dart';
import '../../../../../services/auth/auth.dart';
import '../../../../core/widgets/bottomNavbar/bottom_navigation_bar_widget.dart';
import '../../../notifications/presentation/riverpod/notifications_riverpod.dart';
import '../pages/user_type_selection_page.dart';
import '../riverpod/user_riverpod.dart';

class LogoutBottomSheetWidget extends ConsumerWidget {


  const LogoutBottomSheetWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    var state = ref.watch(logoutProvider);
    return Container(
      padding: EdgeInsets.all(14.sp),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(14.r),
          topRight: Radius.circular(14.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          8.h.verticalSpace,
          SvgPicture.asset(
          AppIcons.logOut,
            width: 40.w,
            color: Colors.redAccent.withValues(alpha: .9),
          ),
          10.h.verticalSpace,
          AutoSizeTextWidget(
            text: "تسجيل الخروج",
            fontSize: 14.6.sp,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
          8.h.verticalSpace,
          AutoSizeTextWidget(
            text:
                "هل تريد حقا تسجيل الخروج؟ سيتوجب عليك تسجيل الدخول مرة أخرى للوصول إلى بياناتك",
            colorText: AppColors.fontColor,
            fontSize: 11.4.sp,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          18.h.verticalSpace,
          DefaultButtonWidget(
            text: "إلغاء",
            height: 38.h,
            background: Colors.redAccent.withValues(alpha: .9),
            borderRadius: 16.sp,
            textSize: 12.sp,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          10.h.verticalSpace,
          CheckStateInPostApiDataWidget(
            state: state,
            messageSuccess: "تم تسجيل الخروج بنجاح",
            functionSuccess: () {
              Auth().logout();
              ref.read(unreadCountProvider.notifier).clear();
              ref.read(activeIndexProvider.notifier).state = 0;
              navigateAndFinish(context, UserTypeSelectionPage());
            },
            bottonWidget: DefaultButtonWidget(
              text: "تسجيل الخروج",
              height: 38.h,
              borderRadius: 16.sp,
              textSize: 11.8.sp,
              background: Colors.transparent,
              textColor: Colors.black87,
              border: Border.all(color: Colors.black12),
              isLoading: state.stateData == States.loading,
              onPressed: () {
                ref.read(logoutProvider.notifier).logout();
              },
            ),
          ),
        ],
      ),
    );
  }
}
