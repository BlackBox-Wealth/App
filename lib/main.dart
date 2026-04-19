import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/router/app_router_old.dart';
import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';

void main() async {
  // Initialize app
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Initialize Firebase
  // TODO: Initialize local storage
  // TODO: Initialize secure storage
  // TODO: Initialize biometrics

  runApp(const ProviderScope(child: SecureWealthGuardianApp()));
}

class SecureWealthGuardianApp extends StatelessWidget {
  const SecureWealthGuardianApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SecureWealth Guardian',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
      localizationsDelegates: const [
        // TODO: Add localization delegates
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        // Add more languages as needed
      ],
    );
  }
}
