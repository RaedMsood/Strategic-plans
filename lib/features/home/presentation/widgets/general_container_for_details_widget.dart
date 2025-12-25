import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GeneralContainerForDetailsWidget extends StatelessWidget {
  final Widget child;

  const GeneralContainerForDetailsWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      margin: EdgeInsets.only(top: 8.h),
      padding: EdgeInsets.all(8.w),
      child: child,
    );
  }
}
