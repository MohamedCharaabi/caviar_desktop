import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/app/app.dart';
import 'package:cavair_descktop/counter/counter.dart';

void main() {
  group('App', () {
    testWidgets('renders CounterPage', (tester) async {
      await tester.pumpWidget(const App());
      expect(find.byType(CounterPage), findsOneWidget);
    });
  });
}
