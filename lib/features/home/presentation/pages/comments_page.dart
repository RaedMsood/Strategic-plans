import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/state/check_state_in_get_api_data_widget.dart';
import '../../../../core/widgets/auto_size_text_widget.dart';
import '../riverpod/strategic_plan_riverpod.dart';
import '../widgets/comment_input_widget.dart';
import '../widgets/comment_item_widget.dart';

class CommentsPage extends ConsumerWidget {
  final int planId;

  const CommentsPage({super.key, required this.planId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var state = ref.watch(getAllCommentsProvider(planId));

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.80,
        child: CheckStateInGetApiDataWidget(
          state: state,
          refresh: () {
            ref.invalidate(getAllCommentsProvider(planId));
          },
          widgetOfData: Column(
            children: [
              Expanded(
                child: state.data.isEmpty
                    ? Center(child: AutoSizeTextWidget(text: "التعليقات فارغة"))
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: state.data.length,
                        itemBuilder: (context, index) {
                          return CommentItemWidget(comment: state.data[index]);
                        },
                      ),
              ),

              CommentInputWidget(planId: planId),
            ],
          ),
        ),
      ),
    );
  }
}
