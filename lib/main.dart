import 'package:flutter/material.dart';
import 'package:news/core/constant/app_strings.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/provider/app_provider/app_settings_provider.dart';
import 'package:news/core/provider/app_provider/app_shared_prefrance_provider.dart';
import 'package:news/core/routes/app_router.dart';
import 'package:news/core/routes/pages_route_name.dart';
import 'package:news/core/theme/theme_manager.dart';
import 'package:news/view_model/artical_bottom_sheet_view_model.dart';
import 'package:news/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSharedPrefranceProvider.initSharedPreferences();
  final appSettingsProvider = AppSettingsProvider();
  await appSettingsProvider.loadSettings();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppSettingsProvider()..loadSettings()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => ArticalBottomSheetViewModel()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var appSettingsProvider = context.watch<AppSettingsProvider>();
    return MaterialApp(
      title: AppStrings.newsAppTitle,
      theme: ThemeManager.lightTheme,
      darkTheme: ThemeManager.darkTheme,
      themeMode: appSettingsProvider.currentThemeMode,
      debugShowCheckedModeBanner: false,
      locale: Locale(appSettingsProvider.currentLanguage),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      initialRoute: PagesRouteName.homeLayout,
      onGenerateRoute: AppRouter.onGenerate,
    );
  }
}
