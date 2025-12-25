import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/main_app_bar_widget.dart';
import '../widget/list_of_type_all_my_tasks_widget.dart';

class MyTasksPage extends StatefulWidget {
  const MyTasksPage({super.key});

  @override
  State<MyTasksPage> createState() => _MyTasksPageState();
}

class _MyTasksPageState extends State<MyTasksPage>  with TickerProviderStateMixin{
  late final TabController _tabController;

  final List<String> _tabs = [
    'الكل',
    'قيد الانتظار',
    'قيد التنفيذ',
    'مكتملة',
    'ملغية',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this)
      ..addListener(() {
        if (_tabController.index != _tabController.previousIndex) {
          setState(() {});
        }
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBarWidget(title: "مهامي"),
      body:Column(
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.center,
            dividerHeight: 0,
            labelColor: Colors.black,
            unselectedLabelColor: const Color(0xff605A65),
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            overlayColor: MaterialStateProperty.all(Colors.transparent),
            tabs: [
              for (int i = 0; i < _tabs.length; i++)
                AnimatedBuilder(
                  animation: _tabController.animation!,
                  builder: (context, _) {
                    final value = _tabController.animation?.value ??
                        _tabController.index.toDouble();
                    final selectness =
                    (1.0 - (value - i).abs()).clamp(0.0, 1.0);
                    final bgColor = Color.lerp(
                        Colors.white,
                        AppColors.primaryColor.withValues(alpha: 0.05),
                        selectness)!;
                    final borderColor = Color.lerp(const Color(0xFFE0E0E0),
                        AppColors.primaryColor, selectness)!;
                    final textColor = Color.lerp(const Color(0xff605A65),
                        AppColors.primaryColor, selectness)!;

                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 14.w,vertical: 8.h),
                      margin: EdgeInsets.symmetric(vertical: 8.h),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(25.r),
                        border: Border.all(
                          color: borderColor,
                          width: 0.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _tabs[i],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: 'ReadexPro',
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                          color: textColor,
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const BouncingScrollPhysics(),
              children: List.generate(
                _tabs.length,
                    (i) => ListOfTypeAllMyTasksWidget(statusId: i),
              ),
            ),
          ),
        ],
      ) ,

    );
  }
}
