import 'package:flutter/material.dart';

List<BoxShadow> defaultShadow({Color? color}) => [
      BoxShadow(
        color: color?.withOpacity(.25) ?? const Color(0x19000000),
        blurRadius: 31,
        offset: const Offset(0, 14),
      ),
      BoxShadow(
        color: color?.withOpacity(.22) ?? const Color(0x16000000),
        blurRadius: 56,
        offset: const Offset(0, 56),
      ),
      BoxShadow(
        color: color?.withOpacity(12) ?? const Color(0x0C000000),
        blurRadius: 75,
        offset: const Offset(0, 125),
      ),
      BoxShadow(
        color: color?.withOpacity(.02) ?? const Color(0x02000000),
        blurRadius: 89,
        offset: const Offset(0, 223),
      ),
      BoxShadow(
        color: color?.withOpacity(0) ?? const Color(0x00000000),
        blurRadius: 97,
        offset: const Offset(0, 348),
      ),
    ];
