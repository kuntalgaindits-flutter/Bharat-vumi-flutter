import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref_impl.dart';
import 'package:bharat_bhumi/core/theme/app_theme.dart';
import 'package:bharat_bhumi/core/providers/locale_provider.dart';
import 'package:bharat_bhumi/features/profile_module/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:bharat_bhumi/l10n/app_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  init();
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadDarkMode();
  }

  Future<void> _loadDarkMode() async {
    final prefs = SharedPrefImpl();
    final isDark = await prefs.getDarkMode();
    if (mounted) {
      setState(() => _isDarkMode = isDark);
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);

    // Listen to dark mode changes
    ref.listen<bool>(darkModeProvider, (_, isDark) {
      if (_isDarkMode != isDark) {
        setState(() => _isDarkMode = isDark);
      }
    });

    return MaterialApp(
      title: 'Bharat Bhumi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: locale,
      navigatorKey: RouteGenerator.navigatorKey,
      initialRoute: RouteGenerator.kSplash,
      onGenerateRoute: RouteGenerator.generateRoute,
      supportedLocales: const [Locale('en'), Locale('hi'), Locale('bn')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
