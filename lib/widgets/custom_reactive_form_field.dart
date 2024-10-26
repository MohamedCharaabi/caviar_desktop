import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/features/providers/virtual_keyboard_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomReactiveFormField<T> extends HookWidget {
  const CustomReactiveFormField({
    super.key,
    required this.formControlName,
    required this.hint,
    this.customHintStyle,
    this.style,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.backgroundColor,
    this.maxCaracters,
    this.formatters,
    this.contentPadding,
    this.textCapitalization,
    this.focusNode,
    this.suffixIconOnTap,
    this.validationMessages,
    this.textInputAction,
  });

  final String hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Icon? suffixIcon;
  final Icon? prefixIcon;
  final Color? backgroundColor;
  final int? maxCaracters;

  final List<TextInputFormatter>? formatters;

  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? customHintStyle;
  final TextStyle? style;
  final TextCapitalization? textCapitalization;
  final FocusNode? focusNode;
  final VoidCallback? suffixIconOnTap;
  final String formControlName;
  final Map<String, String Function(Object)>? validationMessages;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    final keyboardFocusNode = useFocusNode();
    final textEditingController = controller ?? useTextEditingController();

    useEffect(() {
      keyboardFocusNode.addListener(() {
        if (context.mounted) {
          if (keyboardFocusNode.hasFocus) {
            context
                .read<VirtualKeyboardProvider>()
                .setOffsetAndShow(offset: context.virtualKeyboardCenterOffset);

            context.read<VirtualKeyboardProvider>().setTextEditingController(
                  controller: textEditingController,
                );
          } else {
            // context
            //     .read<VirtualKeyboardProvider>()
            //     .setKeyboardVisibility(value: false);
          }
        }
      });
      return () {};
    }, []);

    return Center(
      child: ReactiveTextField<T>(
        formControlName: formControlName,
        validationMessages: validationMessages,
        textInputAction: textInputAction,
        controller: textEditingController,
        // autofocus: true,
        focusNode: focusNode ?? keyboardFocusNode,
        style: style,
        keyboardType: keyboardType,
        maxLength: maxCaracters,
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        inputFormatters: formatters ??
            (keyboardType == TextInputType.number
                ? [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(maxCaracters),
                  ]
                : null),
        obscureText: obscureText,
        decoration: InputDecoration(
          counterText: '',
          hintText: hint,
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(
                horizontal: 0.02.sh,
                vertical: 0.04.sh,
              ),
          hintStyle: customHintStyle ?? context.textTheme.bodySmall,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: context.isDarkTheme ? Colors.white : Colors.black,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: context.isDarkTheme ? Colors.white : Colors.black,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: context.isDarkTheme ? Colors.white : Colors.black,
            ),
          ),
          suffixIcon: SizedBox(
            width: 30,
            height: 30,
            child: suffixIcon != null
                ? InkWell(
                    onTap: suffixIconOnTap,
                    child: suffixIcon,
                  )
                : null,
          ),
          prefixIcon: prefixIcon,
          fillColor: backgroundColor ?? context.colorScheme.surface,
          filled: true,
        ),
      ),
    );
  }
}
