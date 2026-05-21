import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/model/photo_model.dart';
import 'package:web_app_photo/view_model/auth_provider.dart';
import 'package:web_app_photo/view_model/internet_provider.dart';
import 'package:web_app_photo/view_model/profile_images_provider.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'model/user_model.dart';
import 'view/screens/splash/splash_view.dart';
import 'view_model/counter_view_model.dart';
import 'view_model/language_provider.dart';
import 'view_model/photo_view_model.dart';
import 'view_model/theme_provider.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(PhotoModelAdapter());
  await Hive.openBox<PhotoModel>('favorites');
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>('user');
  await Hive.openBox('settings');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final searchNotifier = ValueNotifier<String>('');
  final languageProvider = LanguageProvider();
  await languageProvider.initLanguage();

  runApp(
    MultiProvider(
      providers: [

        ChangeNotifierProvider.value(
          value: languageProvider,
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider()..initTheme(),
        ),
        ChangeNotifierProvider(
          create: (_) => InternetProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthenticationProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CounterViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => PhotoViewModel()..syncFavorites(),
        ),
        ValueListenableProvider<String>.value(
          value: searchNotifier,
        ),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      themeMode: context.watch<ThemeProvider>().themeMode,

      locale: languageProvider.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: SplashView(),
    );
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   title: 'Flutter Demo',
    //
    //   locale: languageProvider.locale,
    //   supportedLocales: const [
    //     Locale('en'),
    //     Locale('ar'),
    //   ],
    //   localizationsDelegates:  [
    //     AppLocalizations.delegate,
    //     GlobalMaterialLocalizations.delegate,
    //     GlobalWidgetsLocalizations.delegate,
    //     GlobalCupertinoLocalizations.delegate,
    //   ],
    //
    //   theme: ThemeData(
    //     brightness: Brightness.light,
    //     textTheme: GoogleFonts.poppinsTextTheme(),
    //   ),
    //
    //   home: SplashView(),
    // );
  }
}