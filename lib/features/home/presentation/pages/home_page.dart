import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/state/check_state_in_get_api_data_widget.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/main_app_bar_widget.dart';
import '../../../../services/auth/auth.dart';
import '../riverpod/strategic_plan_riverpod.dart';
import '../widgets/plan_card_widget.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var state = ref.watch(getAllStrategicPlanProvider);

    return Scaffold(
      appBar: MainAppBarWidget(title: "مرحبا بك ${Auth().name}"),
      body: CheckStateInGetApiDataWidget(
        state: state,
        refresh: () {
          ref.invalidate(getAllStrategicPlanProvider);
        },
        widgetOfData: RefreshIndicator(
          color: AppColors.primaryColor,
          backgroundColor: Colors.white,
          onRefresh: () async {
            ref.invalidate(getAllStrategicPlanProvider);
          },
          child: ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 8.h).copyWith(bottom: 120.h),
            itemCount: state.data.length,
            itemBuilder: (context, index) {
              return PlanCardWidget(data: state.data[index]);
            },
          ),
        ),
      ),
    );
  }
}
