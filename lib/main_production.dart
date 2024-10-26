import 'package:cavair_descktop/app/app.dart';
import 'package:cavair_descktop/bootstrap.dart';
import 'package:cavair_descktop/di/locator.dart';

void main() {
  initLocator();
  bootstrap(() => const App());
}
