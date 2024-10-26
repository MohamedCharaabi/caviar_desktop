import 'dart:io';

import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/string.dart';
import 'package:cavair_descktop/core/global.dart';
import 'package:cavair_descktop/widgets/clickable_animation.dart';
import 'package:cavair_descktop/widgets/custom_reactive_form_field.dart';
import 'package:cavair_descktop/widgets/default_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AddArticleForm extends HookWidget {
  const AddArticleForm({required this.onCloseButtonClick, super.key});

  final VoidCallback onCloseButtonClick;

  FormGroup buildForm() => fb.group(<String, Object>{
        'label': FormControl<String>(
          validators: [Validators.required],
        ),
        'name_en': FormControl<String>(validators: [Validators.required]),
        'name_fr': FormControl<String>(validators: [Validators.required]),
        'desc_en': FormControl<String>(validators: [Validators.required]),
        'desc_fr': FormControl<String>(validators: [Validators.required]),
        'image': FormControl<String>(validators: [Validators.required]),
      });

  @override
  Widget build(BuildContext context) {
    Future<void> onImageSelectClick(FormGroup form) async {
      final picker = ImagePicker();
      final imageFile = await picker.pickImage(source: ImageSource.gallery);
      if (imageFile != null) {
        form.updateValue({...form.value, 'image': imageFile.path});
        kLogger.d('[add_article_form] image file: ${imageFile.path}');
      } else {
        kLogger.d('[add_article_form] imageFile is null!!');
      }
    }

    Future<void> onSubmitClick(FormGroup form) async {
      if (form.valid) {
        print(form.value);

        


      } else {
        form.markAllAsTouched();
      }
    }

    return ReactiveFormBuilder(
      form: buildForm,
      builder: (context, form, child) {
        kLogger.d(
            '[add_article_form] form values: ${form.rawValue} ** ${form.value}');

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'New Article'.hardcoded,
                    style: context.textTheme.titleMedium,
                  ),
                  ClickableAnimation(
                    onTap: onCloseButtonClick,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.colorScheme.secondary,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(Icons.close, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
              const Gutter(),
              const Gutter(),
              Text('Label'.hardcoded),
              CustomReactiveFormField<String>(
                hint: 'Label'.hardcoded,
                formControlName: 'label',
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'This input is required.'.hardcoded,
                },
                textInputAction: TextInputAction.next,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              const Gutter(),
              Text('Name (en)'.hardcoded),
              CustomReactiveFormField<String>(
                hint: 'English name'.hardcoded,
                formControlName: 'name_en',
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'This input is required.'.hardcoded
                },
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              const Gutter(),
              Text('Name (fr)'.hardcoded),
              CustomReactiveFormField<String>(
                hint: 'French name'.hardcoded,
                formControlName: 'name_fr',
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'This input is required.'.hardcoded
                },
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              const Gutter(),
              Text('Description (en)'.hardcoded),
              CustomReactiveFormField<String>(
                hint: 'English description'.hardcoded,
                formControlName: 'desc_en',
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'This input is required.'.hardcoded
                },
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              const Gutter(),
              Text('Description (fr)'.hardcoded),
              CustomReactiveFormField<String>(
                hint: 'French description'.hardcoded,
                formControlName: 'desc_fr',
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'This input is required.'.hardcoded,
                },
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              const Gutter(),
              Text('Image'.hardcoded),
              InkWell(
                onTap: () async {
                  await onImageSelectClick(form);
                },
                child: DottedBorder(
                  color: Colors.white,
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(16),
                  dashPattern: const [6],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: form.rawValue['image'] != null
                          ? Image(
                              image: FileImage(
                                File(form.rawValue['image']! as String),
                              ),
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const CircularProgressIndicator();
                              },
                            )
                          : const Icon(
                              Icons.add_rounded,
                              size: 45,
                            ),
                    ),
                  ),
                ),
              ),
              if (form.getError('image') != null)
                Text(
                  'This input is required.'.hardcoded,
                  style:
                      context.textTheme.bodySmall?.copyWith(color: Colors.red),
                ),
              const Gutter(),
              const Gutter(),
              Center(
                child: ClickableAnimation(
                  onTap: () {
                    onSubmitClick(form);
                  },
                  child: DefaultButton(
                    text: 'Add Article'.hardcoded,
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 50),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
