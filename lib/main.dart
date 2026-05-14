import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:web_app_photo/model/photo_model.dart';
import 'package:web_app_photo/view/screens/signin/signin_view.dart';
import 'package:web_app_photo/view/screens/signup/signup_view.dart';
import 'package:web_app_photo/view_model/auth_provider.dart';
import 'package:web_app_photo/view_model/internet_provider.dart';
import 'package:web_app_photo/view_model/profile_images_provider.dart';
import 'package:web_app_photo/view_model/theme_provider.dart';
import 'firebase_options.dart';
import 'view/screens/splash/splash_view.dart';
import 'view_model/counter_view_model.dart';
import 'view_model/photo_view_model.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await Supabase.initialize(

  final searchNotifier = ValueNotifier<String>('');

  runApp(
    MultiProvider(
      providers: [

        ChangeNotifierProvider(
          create: (_) =>  InternetProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) =>  AuthenticationProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) =>  ProfileProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => PhotoViewModel(),
        ),

        ChangeNotifierProvider(
          create: (_) => CounterViewModel(),
        ),

        StreamProvider<List<PhotoModel>>(
          initialData: const [],
          create: (_) => PhotoViewModel().fetchPhotos(),
          catchError: (_, error) {

            return [];
          },
        ),

        // ChangeNotifierProvider(
        //     create: (_)=> ThemeProvider()),

        ValueListenableProvider<String>.value(
          value: searchNotifier, ),

      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   // final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      //themeMode: themeProvider.themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),

      home: SplashView(),
    );
  }
}