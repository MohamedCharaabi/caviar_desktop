import 'package:cavair_descktop/core/extensions/context.dart';


import 'package:cavair_descktop/widgets/default_shadow.dart';


import 'package:flutter/material.dart';


class DefaultButton extends StatelessWidget {

  const DefaultButton({
    required this.text,
    super.key,
    this.padding,
    this.borderRadius,
    this.color,
    this.borderColor,
    this.textColor,
  });


  final String text;


  final EdgeInsetsGeometry? padding;


  final BorderRadius? borderRadius;


  final Color? color;


  final Color? borderColor;


  final Color? textColor;


  @override

  Widget build(BuildContext context) {

    return DecoratedBox(

      decoration: ShapeDecoration(

        color: color ?? context.theme.colorScheme.secondary,

        shape: RoundedRectangleBorder(

          side: BorderSide(

            color: borderColor ?? context.theme.colorScheme.secondary,

          ),

          borderRadius: borderRadius ?? BorderRadius.circular(8),

        ),

        shadows: defaultShadow(),

      ),

      child: Padding(

        padding:

            padding ?? const EdgeInsets.symmetric(vertical: 15, horizontal: 15),

        child: Text(

          text,

          style: context.textTheme.bodyMedium

              ?.copyWith(color: textColor ?? Colors.black, fontSize: 18),

        ),

      ),

    );

  }

}

