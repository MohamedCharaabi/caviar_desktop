import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';

import 'package:cavair_descktop/core/constants/app_colors.dart';
import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/utils/safe_print.dart';
import 'package:cavair_descktop/features/providers/virtual_keyboard_provider.dart';
import 'package:cavair_descktop/widgets/virtual_keyboard/default_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class DraggableKeyboard extends StatelessWidget {
  const DraggableKeyboard({
    required this.parent,
    required this.feedback,
    this.defaultOffset = Offset.zero,
    super.key,
  });

  final Widget parent;

  final Widget feedback;
  final Offset defaultOffset;

  @override
  Widget build(BuildContext context) {
    void onDragEnd(DraggableDetails details) {
      safePrint('test_page', ' onDragEnd: ${details.offset}');
      final maxX = .5.sw - .05.sw;
      final maxY = .5.sh - .05.sh;
      final adjustedOffset = Offset(
        max(.05.sw, min(maxX, details.offset.dx)),
        max(.05.sh, min(maxY, details.offset.dy)),
      );

      if (context.mounted) {
        context
            .read<VirtualKeyboardProvider>()
            .setOffsetAndShow(offset: adjustedOffset);
      }
    }

    return Stack(
      children: <Widget>[
        parent,
        Consumer<VirtualKeyboardProvider>(
          builder: (context, state, _) {
            final offset = state.virtualKeyboardData.showKeyboard
                ? state.virtualKeyboardData.offset
                : context.hiddenVirtualKeyboardOffset;

            safePrint('test_page', 'offset: $offset');

            return AnimatedPositioned(
              duration: const Duration(milliseconds: 500),
              top: offset.dy,
              left: offset.dx,
              right: .5.sw - offset.dx,
              bottom: .5.sh - offset.dy,
              child: SizedBox(
                width: .5.sw,
                height: .5.sh,
                child: Draggable(
                  onDragEnd: onDragEnd,
                  feedbackOffset: offset,
                  feedback: feedback,
                  childWhenDragging: SizedBox.square(
                    dimension: 100,
                    child: FittedBox(
                      child: Container(
                        width: .5.sw,
                        height: .5.sh,
                        color: AppColors.primaryPurple.withOpacity(0.5),
                      ),
                    ),
                  ),
                  onDraggableCanceled: (_, __) {
                    safePrint('', 'Drag Canceled');
                  },
                  child: SizedBox(
                    width: .5.sw,
                    height: .5.sh,
                    child: FittedBox(
                      child: DefaultKeyboard(
                        controller:
                            state.virtualKeyboardData.textEditingController,
                        isAutoVisible: state.virtualKeyboardData.isAutoVisible,
                        onKeyPressed: (l) {},
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
