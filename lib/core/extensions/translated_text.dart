import 'package:cavair_descktop/domain/entities/translated_text/translated_text.dart';

extension TranslatedTextExtension on TranslatedText {
  String currentText(String defaultText, String languageCode) {
    switch (languageCode) {
      case 'fr':
        return fr;
      case 'en':
        return en;
      case 'ar':
        return ar;
      default:
        return defaultText;
    }
  }
}
