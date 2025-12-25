import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_images.dart';
import '../../../../core/helpers/navigateTo.dart';
import '../../../../core/state/check_state_in_post_api_data_widget.dart';
import '../../../../core/state/state.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../../../../core/widgets/bottomNavbar/bottom_navigation_bar_widget.dart';
import '../../../../core/widgets/buttons/default_button.dart';
import '../../../../core/widgets/secondary_app_bar_widget.dart';
import '../../../../core/widgets/text_form_field.dart';
import '../../../../services/auth/auth.dart';
import '../../../notifications/presentation/riverpod/notifications_riverpod.dart';
import '../riverpod/user_riverpod.dart';

class LogInPage extends ConsumerStatefulWidget {
  final int userType;

  const LogInPage({super.key, required this.userType});

  @override
  ConsumerState<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends ConsumerState<LogInPage> {
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var state = ref.watch(userProvider);

    return Scaffold(
      backgroundColor: Color(0xfff8f8f8),
      appBar: SecondaryAppBarWidget(
        title: "تسجيل الدخول",
        fontSize: 14.sp,
        backgroundColor: Color(0xfff8f8f8),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(AppImages.university2),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeTextWidget(
                      text: widget.userType == 1
                          ? "الرقم الاكاديمي"
                          : "البريد الالكتروني",
                      fontSize: 11.sp,
                      colorText: Colors.black87,
                    ),
                    6.h.verticalSpace,
                    Visibility(
                      visible: widget.userType == 1,
                      replacement: TextFormFieldWidget(
                        controller: emailController,
                        type: TextInputType.emailAddress,
                        hintText: "إدخل البريد الالكتروني",
                        fieldValidator: (value) {
                          if (value == null || value.toString().isEmpty) {
                            return "يرجى إدخال البريد الالكتروني";
                          }
                          return null;
                        },
                      ),
                      child: TextFormFieldWidget(
                        controller: numberController,
                        type: TextInputType.number,
                        hintText: "إدخل الرقم الاكاديمي",
                        fieldValidator: (value) {
                          if (value == null || value.toString().isEmpty) {
                            return "يرجى إدخال الرقم الاكاديمي";
                          }
                          return null;
                        },
                      ),
                    ),
                    16.h.verticalSpace,
                    AutoSizeTextWidget(
                      text: "كلمة المرور",
                      fontSize: 11.sp,
                      colorText: Colors.black87,
                    ),
                    6.h.verticalSpace,
                    TextFormFieldWidget(
                      controller: passController,
                      type: TextInputType.text,
                      hintText: "إدخل كلمة المرور",
                      fieldValidator: (value) {
                        if (value == null || value.toString().isEmpty) {
                          return "يرجى إدخال كلمة المرور";
                        }
                        return null;
                      },
                    ),
                    38.h.verticalSpace,
                    CheckStateInPostApiDataWidget(
                      state: state,
                      messageSuccess: "تم تسجيل الدخول بنجاح",
                      functionSuccess: () {
                        Auth().login(state.data);
                        navigateAndFinish(context, BottomNavigationBarWidget());
                        ref.read(unreadCountProvider.notifier).refresh();
                      },
                      bottonWidget: DefaultButtonWidget(
                        text: "تسجيل الدخول",
                        isLoading: state.stateData == States.loading,
                        onPressed: () async {
                          final isValid = formKey.currentState!.validate();

                          if (isValid) {
                            FocusManager.instance.primaryFocus?.unfocus();
                            ref
                                .read(userProvider.notifier)
                                .logIn(
                                  login: widget.userType == 1
                                      ? numberController.text
                                      : emailController.text,
                                  password: passController.text,
                                  deviceToken: await Auth().getFcmToken(),
                                );
                          }
                        },
                      ),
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
