import 'package:flutter_test/flutter_test.dart';
import 'package:shopease/app.dart';

void main() {
  testWidgets('App initialization test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App(isLoggedIn: false));

    // Expect the app to build without crashing.
    expect(find.byType(App), findsOneWidget);
  });
}
