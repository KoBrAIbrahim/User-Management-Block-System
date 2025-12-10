import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

// Providers
import 'providers/user_provider.dart';
import 'providers/block_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/locale_provider.dart';

// Services
import 'services/api_service.dart';
import 'services/storage_service.dart';
import 'services/firebase_storage_service.dart';

// Screens
import 'screens/home_screen.dart';

// Theme
import 'theme/app_theme.dart';

// Firebase
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with options
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize storage service
  final storageService = await StorageService.init();

  runApp(MyApp(storageService: storageService));
}

class MyApp extends StatelessWidget {
  final StorageService storageService;

  const MyApp({super.key, required this.storageService});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Services
        Provider<StorageService>.value(value: storageService),
        Provider<ApiService>(create: (_) => ApiService()),
        Provider<FirebaseStorageService>(
          create: (_) => FirebaseStorageService(),
        ),

        // Providers
        ChangeNotifierProvider<ThemeProvider>(
          create: (context) => ThemeProvider(storageService: storageService),
        ),
        ChangeNotifierProvider<LocaleProvider>(
          create: (context) => LocaleProvider(storageService: storageService),
        ),
        ChangeNotifierProvider<BlockProvider>(
          create: (context) => BlockProvider(storageService: storageService),
        ),
        ChangeNotifierProvider<UserProvider>(
          create: (context) => UserProvider(
            apiService: context.read<ApiService>(),
            storageService: storageService,
          ),
        ),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, _) {
          return MaterialApp(
            // App Info
            title: 'User Management',
            debugShowCheckedModeBanner: false,

            // Theme
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,

            // Localization
            locale: localeProvider.locale,
            supportedLocales: LocaleProvider.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            // Home
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
