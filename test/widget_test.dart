import 'package:flutter_test/flutter_test.dart';
import 'package:rimir_services_repairs_app/main.dart';
import 'package:rimir_services_repairs_app/screens/home_screen.dart';
import 'package:rimir_services_repairs_app/screens/splash_screen.dart';

void main() {
  testWidgets('Splash screen opens then navigates to home', (WidgetTester tester) async {
    await tester.pumpWidget(const RicMirServicesApp());

    expect(find.byType(SplashScreen), findsOneWidget);

    // Advance fake time so the 2-second splash timer can fire.
    await tester.pump(const Duration(seconds: 2));

    // Let navigation/remaining frames finish.
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}