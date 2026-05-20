import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @splash.
  ///
  /// In en, this message translates to:
  /// **'Save and Explore Amazing Photos'**
  String get splash;

  /// No description provided for @homeScreen.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get homeScreen;

  /// No description provided for @favScreen.
  ///
  /// In en, this message translates to:
  /// **'Favorite Photos'**
  String get favScreen;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search photos...'**
  String get search;

  /// No description provided for @noFoundFav.
  ///
  /// In en, this message translates to:
  /// **'No favorite photos found'**
  String get noFoundFav;

  /// No description provided for @singInwelcom.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get singInwelcom;

  /// No description provided for @singInwelcom1.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get singInwelcom1;

  /// No description provided for @singInwelcom2.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get singInwelcom2;

  /// No description provided for @singUpwelcom.
  ///
  /// In en, this message translates to:
  /// **'Hi,'**
  String get singUpwelcom;

  /// No description provided for @singUpwelcom1.
  ///
  /// In en, this message translates to:
  /// **'Welcome to our photo app'**
  String get singUpwelcom1;

  /// No description provided for @singUpwelcom2.
  ///
  /// In en, this message translates to:
  /// **'Join Now'**
  String get singUpwelcom2;

  /// No description provided for @singUpwelcom3.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get singUpwelcom3;

  /// No description provided for @singUpwelcom4.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get singUpwelcom4;

  /// No description provided for @singUpwelcom5.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get singUpwelcom5;

  /// No description provided for @singUpwelcom6.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get singUpwelcom6;

  /// No description provided for @singUpwelcom7.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get singUpwelcom7;

  /// No description provided for @singUpwelcom8.
  ///
  /// In en, this message translates to:
  /// **'Start now'**
  String get singUpwelcom8;

  /// No description provided for @singUpwelcom9.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get singUpwelcom9;

  /// No description provided for @enterAge.
  ///
  /// In en, this message translates to:
  /// **'Please enter your age'**
  String get enterAge;

  /// No description provided for @enternumAge.
  ///
  /// In en, this message translates to:
  /// **'Age must be a number'**
  String get enternumAge;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get enterName;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome {name}'**
  String welcomeUser(Object name);

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @errornumPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get errornumPhone;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @internetconnect.
  ///
  /// In en, this message translates to:
  /// **'️⚠️ No internet connection'**
  String get internetconnect;

  /// No description provided for @internetmessage.
  ///
  /// In en, this message translates to:
  /// **'Make sure you\'re connected to Wi-Fi or mobile data'**
  String get internetmessage;

  /// No description provided for @internettryagain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get internettryagain;

  /// No description provided for @completeyourProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get completeyourProfile;

  /// No description provided for @nouserfound.
  ///
  /// In en, this message translates to:
  /// **'No user found'**
  String get nouserfound;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back 👋'**
  String get welcomeBack;

  /// No description provided for @googleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google Sign-In Failed'**
  String get googleFailed;

  /// No description provided for @chooseProPic.
  ///
  /// In en, this message translates to:
  /// **'Choose Profile Picture'**
  String get chooseProPic;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @myFav.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get myFav;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'LogOut'**
  String get logOut;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
