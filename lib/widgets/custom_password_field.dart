import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CustomPasswordField extends HookWidget {
  const CustomPasswordField({
    required this.hint,
    super.key,
    this.customHintStyle,
    this.style,
    this.controller,
    this.keyboardType,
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
    this.obscureEyesuffix = false,
  });

  final String hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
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
  final bool obscureEyesuffix;
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final showObscureText = useState(true);
    void togglePasswordView() {
      showObscureText.value = !showObscureText.value;
    }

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
        obscureText: (obscureEyesuffix && !showObscureText.value) || false,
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
            child: suffixIcon == null || obscureEyesuffix
                ? InkWell(
                    onTap: togglePasswordView,
                    child: Icon(
                      showObscureText.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  )
                : InkWell(
                    onTap: suffixIconOnTap,
                    child: suffixIcon,
                  ),
          ),
          prefixIcon: prefixIcon,
          fillColor: backgroundColor ?? context.theme.colorScheme.surface,
          filled: true,
        ),
      ),
    );
  }
}
