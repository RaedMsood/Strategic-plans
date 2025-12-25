import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/state/check_state_in_get_api_data_widget.dart';
import '../../../../core/widgets/online_images_widget.dart';
import '../../../../core/widgets/secondary_app_bar_widget.dart';
import '../riverpod/strategic_plan_riverpod.dart';
import '../widgets/st_plan_attachments_widget.dart';
import '../widgets/st_plan_departments_widget.dart';
import '../widgets/st_plan_info_widget.dart';
import '../widgets/st_plan_tasks_widget.dart';

class StrategicPlanDetailsPage extends ConsumerWidget {
  final int planId;

  const StrategicPlanDetailsPage({super.key, required this.planId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var state = ref.watch(getStrategicPlanDetailsProvider(planId));

    return Scaffold(
      appBar: SecondaryAppBarWidget(title: "التفاصيل"),
      body: CheckStateInGetApiDataWidget(
        state: state,
        widgetOfData: SingleChildScrollView(
          child: Column(
            children: [
              if ((state.data.mainImage ?? '').isNotEmpty)
                OnlineImagesWidget(
                  imageUrl: state.data.mainImage ?? '',
                  size: Size(double.infinity, 240.h),
                ),
              StrategicPlanInfoWidget(data: state.data),
              StrategicPlanDepartmentsWidget(
                departments: state.data.departments,
              ),
              StrategicPlanTasksWidget(tasks: state.data.tasks),
              if(state.data.attachments.isNotEmpty)
              StrategicPlanAttachmentsWidget(
                attachments: state.data.attachments,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
