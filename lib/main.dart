import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/core/security/lock_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();

  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(sharedPreferences),
    ],
  );

  // Init cache and lock immediately if MPIN is set (covers cold start + kill+reopen)
  await container.read(appLockServiceProvider).init();
  if (container.read(appLockServiceProvider).hasMpinSync) {
    container.read(appLockedProvider.notifier).state = true;
  }

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const WealthVaultApp(),
    ),
  );
}

class WealthVaultApp extends ConsumerStatefulWidget {
  const WealthVaultApp();

  @override
  ConsumerState<WealthVaultApp> createState() => _WealthVaultAppState();
}

class _WealthVaultAppState extends ConsumerState<WealthVaultApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      if (ref.read(appLockServiceProvider).hasMpinSync) {
        ref.read(appLockedProvider.notifier).state = true;
      }
    }
    // Catch cases where paused was missed (quick app switch on Android)
    if (state == AppLifecycleState.resumed) {
      if (ref.read(appLockServiceProvider).hasMpinSync &&
          !ref.read(appLockedProvider)) {
        ref.read(appLockedProvider.notifier).state = true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(goRouterProvider);
    final themeMode = ref.watch(themeProvider);
    final locale = ref.watch(languageProvider);
    final isLocked = ref.watch(appLockedProvider);

    return MaterialApp.router(
      title: 'WealthVault ',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      locale: locale,
      routerConfig: router,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('hi')],
      builder: (context, child) {
        if (isLocked) {
          return LockScreen(
            onUnlocked: () {
              ref.read(appLockedProvider.notifier).state = false;
            },
          );
        }
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
