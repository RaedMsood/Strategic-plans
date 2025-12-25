import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:strategic_plans/services/auth/auth.dart';
import '../../../features/home/presentation/pages/home_page.dart';
import '../../../features/my_tasks/presentation/pages/my_tasks_page.dart';
import '../../../features/user/presentation/pages/profile_page.dart';
import '../../constants/app_icons.dart';
import '../../helpers/exit_from_the_app.dart';
import '../../theme/app_colors.dart';
import 'design_for_bottom_navigation_bar_widget.dart';

var activeIndexProvider = StateProvider<int>((ref) => 0);

class BottomNavigationBarWidget extends ConsumerStatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  ConsumerState createState() => _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState
    extends ConsumerState<BottomNavigationBarWidget> {
  // final List<Widget> _pages = [
  //   const ExitFromAppWidget(child: HomePage()),
  //   if (Auth().userType == 2) const ExitFromAppWidget(child: MyTasksPage()),
  //   const ExitFromAppWidget(child: ProfilePage()),
  //   // const ExitFromAppWidget(child: MyBookingsPage()),
  //   // const ExitFromAppWidget(child: ProfilePage()),
  // ];

  @override
  Widget build(BuildContext context) {
    var activeIndex = ref.watch(activeIndexProvider);
    final userType = Auth().userType;

    final pages = <Widget>[
      const ExitFromAppWidget(child: HomePage()),
      if (userType == 2) const ExitFromAppWidget(child: MyTasksPage()),
      const ExitFromAppWidget(child: ProfilePage()),
    ];
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarContrastEnforced: true,
      ),
      child: Scaffold(
        extendBody: true,
        body: pages[activeIndex],
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: 12.w,
            ).copyWith(bottom: 12.h),
            padding: EdgeInsets.symmetric(vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(48.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.greySwatch.shade100,
                  blurRadius: 10,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  AppIcons.home,
                  AppIcons.homeActive,
                  "الرئيسية",
                  0,
                  activeIndex,
                ),
                if (userType == 2)
                  _buildNavItem(
                    AppIcons.myReservations,
                    AppIcons.myReservationsActive,
                    "مهامي",
                    1,
                    activeIndex,
                  ),
                _buildNavItem(
                  AppIcons.profile,
                  AppIcons.profileActive,
                  "حسابي",
                  userType == 2 ? 2 : 1,
                  activeIndex,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    String icon,
    String activeIcon,
    String label,
    int index,
    int activeIndex,
  ) {
    return DesignForBottomNavigationBarWidget(
      icon: icon,
      activeIcon: activeIcon,
      label: label,
      active: activeIndex == index,
      onTap: () {
        if (mounted) {
          ref.read(activeIndexProvider.notifier).state = index;
        }
      },
    );
  }
}
