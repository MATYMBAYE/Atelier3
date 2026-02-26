import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/state/auth_provider.dart';
import 'features/cart/state/cart_provider.dart';
import 'router/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: Builder(builder: (context) {
        final auth = context.watch<AuthProvider>();
        final router = createRouter(auth);

        return MaterialApp.router(
          routerConfig: router,
        );
      }),
    );
  }
}