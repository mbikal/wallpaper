import 'package:flutter/material.dart';
import 'package:wally/routes.dart';
import 'package:wally/theme.dart';

class WallyApp extends StatelessWidget {
  const WallyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wally Paper',
      debugShowCheckedModeBanner: false,
      theme: WallyTheme.light(),
      initialRoute: WallyRoutes.home,
      onGenerateRoute: WallyRoutes.onGenerateRoute,
    );
  }
}
