import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/core/di/injection_container.dart';
import 'package:movie_app/main.dart';

void main() {
  testWidgets('MovieDiscoveryApp smoke test', (WidgetTester tester) async {
    await initServiceLocator();
    await tester.pumpWidget(const MovieDiscoveryApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.byType(MovieDiscoveryApp), findsOneWidget);
  });
}

