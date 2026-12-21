import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/app.dart';
import 'package:my_campus/core/routes/app_routes.dart';
import 'package:my_campus/injection_container.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await sl.reset();
    await initDependencies();
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('MyCampusApp renders login screen when initialRoute is login',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MyCampusApp(initialRoute: AppRoutes.login),
    );
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('CU-2023-8841'), findsOneWidget);
  });
}
