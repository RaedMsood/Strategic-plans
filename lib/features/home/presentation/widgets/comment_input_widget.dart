import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/state/check_state_in_post_api_data_widget.dart';
import '../../../../core/state/state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/text_form_field.dart';
import '../riverpod/strategic_plan_riverpod.dart';

class CommentInputWidget extends ConsumerStatefulWidget {
  final int planId;

  const CommentInputWidget({super.key, required this.planId});

  @override
  ConsumerState<CommentInputWidget> createState() => _CommentInputWidgetState();
}

class _CommentInputWidgetState extends ConsumerState<CommentInputWidget> {
  TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var state = ref.watch(addCommentProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        spacing: 4.w,
        children: [
          Expanded(
            child: TextFormFieldWidget(
              controller: commentController,
              hintText: "اكتب تعليقًا...",
              hintTextColor: AppColors.mainColorFont,
              hintFontSize: 12.sp,
              fillColor: const Color(0xffF0F2F5),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
          ),

          CheckStateInPostApiDataWidget(
            state: state,
            hasMessageSuccess: false,
            functionSuccess: () {
              final addState = ref.read(addCommentProvider);
              ref
                  .read(getAllCommentsProvider(widget.planId).notifier)
                  .addCommentToList(addState.data);
              commentController.clear();
            },
            bottonWidget: state.stateData == States.loading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                      strokeWidth: 2.w,
                      padding: EdgeInsets.all(8.sp),
                    ),
                  )
                : IconButton(
                    onPressed: () {
                      if (commentController.text.trim().isEmpty) return;
                      FocusManager.instance.primaryFocus?.unfocus();
                      ref
                          .read(addCommentProvider.notifier)
                          .addComment(
                            planId: widget.planId,
                            comment: commentController.text,
                          );
                    },
                    icon: Icon(
                      Icons.send,
                      color: AppColors.primaryColor,
                      size: 24.sp,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
