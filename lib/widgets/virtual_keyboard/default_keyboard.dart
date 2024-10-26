import 'package:cavair_descktop/core/constants/app_colors.dart';
import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/string.dart';
import 'package:cavair_descktop/features/providers/virtual_keyboard_provider.dart';
import 'package:cavair_descktop/widgets/clickable_animation.dart';
import 'package:cavair_descktop/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:virtual_keyboard_multi_language/virtual_keyboard_multi_language.dart';

class DefaultKeyboard extends HookWidget {
  const DefaultKeyboard({
    required this.onKeyPressed,
    required this.isAutoVisible,
    this.controller,
    super.key,
  });

  final ValueChanged<VirtualKeyboardKey> onKeyPressed;
  final TextEditingController? controller;
  final bool isAutoVisible;

  @override
  Widget build(BuildContext context) {
    void onCloseButtonClick() {
      context.read<VirtualKeyboardProvider>().hideKeyboard(
            value: false,
            hideOffset: context.hiddenVirtualKeyboardOffset,
          );
    }

    void toggleAutoVisibility() {
      context
          .read<VirtualKeyboardProvider>()
          .setKeyboardAutoVisibility(value: !isAutoVisible);
    }

    void centerHeaderOnPressed() {
      context
          .read<VirtualKeyboardProvider>()
          .setOffsetAndShow(offset: context.virtualKeyboardCenterOffset);
    }

    return Material(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.primaryPurple,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 13.r, right: 13.r, bottom: 13.r),
          child: SizedBox(
            width: .5.sw,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  child: Padding(
                    padding: EdgeInsets.only(top: 13.r),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RoundedButton(
                          onClick: toggleAutoVisibility,
                          child: Padding(
                            padding: EdgeInsets.all(4.r),
                            child: Text(
                              isAutoVisible
                                  ? 'Manual'.hardcoded
                                  : 'Auto'.hardcoded,
                              style: context.textTheme.bodyMedium
                                  ?.copyWith(color: Colors.black),
                            ),
                          ),
                        ),
                        ClickableAnimation(
                          onTap: centerHeaderOnPressed,
                          child: Container(
                            height: 30.r,
                            width: .4.sw,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.2),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                        ),
                        ClickableAnimation(
                          onTap: onCloseButtonClick,
                          useInkWell: false,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.colorScheme.secondary,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(4.r),
                              child:
                                  const Icon(Icons.close, color: Colors.black),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                10.verticalSpace,
                VirtualKeyboard(
                  height: .45.sh,
                  width: .5.sw,
                  textColor: Colors.white,
                  fontSize: 20.sp,
                  textController: controller,
                  defaultLayouts: const [
                    VirtualKeyboardDefaultLayouts.English,
                    VirtualKeyboardDefaultLayouts.Arabic,
                  ],
                  type: VirtualKeyboardType.Alphanumeric,
                  onKeyPress: onKeyPressed,
                  //   builder: (context, key) {
                  //     return DecoratedBox(
                  //       decoration: const BoxDecoration(
                  //         shape: BoxShape.circle,
                  //         color: AppColors.primary,
                  //       ),
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(15),
                  //         child: Text('${key.text}'),
                  //       ),
                  //     );
                  //   },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
