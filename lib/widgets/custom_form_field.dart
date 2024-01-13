import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CustomFormField extends HookWidget {
  const CustomFormField({
    super.key,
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
    this.onChanged,
    this.formatters,
    this.validator,
    this.contentPadding,
    this.textCapitalization,
    this.focusNode,
    this.suffixIconOnTap,
  });

  final String hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Icon? suffixIcon;
  final Icon? prefixIcon;
  final Color? backgroundColor;
  final int? maxCaracters;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? formatters;
  final FormFieldValidator<String?>? validator;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? customHintStyle;
  final TextStyle? style;
  final TextCapitalization? textCapitalization;
  final FocusNode? focusNode;
  final VoidCallback? suffixIconOnTap;
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return Center(
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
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
        validator: (value) {
          final validationResult = validator?.call(value);
          return validationResult;
        },
        obscureText: obscureText,
        onChanged: onChanged,
        decoration: InputDecoration(
          counterText: '',
          hintText: hint,
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(
                horizontal: h * 0.02,
                vertical: h * 0.04,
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
