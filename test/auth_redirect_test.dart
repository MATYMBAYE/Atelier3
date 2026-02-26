import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:atelier_quatre/features/auth/state/auth_provider.dart';
import 'package:atelier_quatre/router/app_router.dart';

void main() {
  testWidgets('Redirect non auth to login', (tester) async {
    final auth = AuthProvider();

    final router = createRouter(auth);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: auth,
        child: MaterialApp.router(
          routerConfig: router,
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text("Se connecter"), findsOneWidget);
  });
}