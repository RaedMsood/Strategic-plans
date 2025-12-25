import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/bottomNavbar/bottom_navigation_bar_widget.dart';
import '../../../../services/auth/auth.dart';
import 'user_type_selection_page.dart';

class LaunchPage extends StatefulWidget {
  const LaunchPage({super.key});

  @override
  State<LaunchPage> createState() => _LaunchPageState();
}

class _LaunchPageState extends State<LaunchPage> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  void nav() async {
    await Future.delayed(const Duration(seconds: 3)).then((value) async {
      if (Auth().loggedIn) {
        navigateAndFinish(context, const BottomNavigationBarWidget());
      } else {
        navigateAndFinish(context, const UserTypeSelectionPage());
      }
    });
  }

  @override
  void initState() {
    super.initState();

    // Animation setup
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOutBack,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    );

    // Start animation
    _logoController.forward();

    nav();
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final view = MediaQuery.of(context);
    final bottomInset = view.viewPadding.bottom;
    final topInset = view.viewPadding.top;
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppColors.primarySwatch.shade300,
          systemNavigationBarDividerColor: AppColors.primarySwatch.shade300,
          systemNavigationBarIconBrightness: Brightness.light,
          systemNavigationBarContrastEnforced: false,
        ),
        child: Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.fromLTRB(
            14.sp,
            topInset + 14.sp,
            14.sp,
            bottomInset + 14.sp,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryColor,
                AppColors.primarySwatch.shade600.withValues(alpha: .4),
                AppColors.primarySwatch.shade400.withValues(alpha: .4),
                AppColors.primarySwatch.shade400,
                AppColors.primarySwatch.shade300,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: AutoSizeTextWidget(
                  text: "متابعة تنفيذ الخطط الاستراتيجية في الجامعات",
                  fontSize: 18.sp,
                  maxLines: 2,
                  colorText: AppColors.whiteColor,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
