import 'package:flutter/foundation.dart';

void safePrint(String tag, String text) {
  if (kDebugMode) {
    print('[$tag] $text');
  } else {
    debugPrint('[$tag] $text');
  }
}
