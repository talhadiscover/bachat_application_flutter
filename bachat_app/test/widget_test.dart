import 'package:bachat_app/config/env/app_environment.dart';
import 'package:bachat_app/core/di/injection.dart';
import 'package:bachat_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders login screen', (tester) async {
    AppEnvironment.configure(Environment.dev);
    await configureDependencies();

    await tester.pumpWidget(const BachatApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
