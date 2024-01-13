import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/features/auth/bloc/bloc.dart';
import 'package:cavair_descktop/widgets/clickable_animation.dart';
import 'package:cavair_descktop/widgets/custom_form_field.dart';
import 'package:cavair_descktop/widgets/custom_password_field.dart';
import 'package:cavair_descktop/widgets/default_button.dart';
import 'package:cavair_descktop/widgets/default_shadow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';

class AuthBody extends StatelessWidget {
  const AuthBody({super.key});

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final width = context.width;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Center(
          child: Container(
            // height: height * .5,
            width: width * .5,
            padding: const EdgeInsets.all(20),
            decoration: ShapeDecoration(
              color: context.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              shadows: defaultShadow(),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Email',
                      style: context.textTheme.bodyMedium,
                    ),
                    const Gutter(),
                    const CustomFormField(hint: 'example@gmail.com'),
                  ],
                ),
                const Gutter(),
                const Gutter(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Password',
                      style: context.textTheme.bodyMedium,
                    ),
                    const Gutter(),
                    const CustomPasswordField(
                      hint: '********',
                      obscureEyesuffix: true,
                    ),
                  ],
                ),
                const Gutter(),
                const Gutter(),
                const ClickableAnimation(child: DefaultButton(text: 'Sign in')),
              ],
            ),
          ),
        );
      },
    );
  }
}
