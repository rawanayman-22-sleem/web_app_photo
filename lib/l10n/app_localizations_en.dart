// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get splash => 'Save and Explore Amazing Photos';

  @override
  String get homeScreen => 'Photos';

  @override
  String get favScreen => 'Favorite Photos';

  @override
  String get search => 'Search photos...';

  @override
  String get noFoundFav => 'No favorite photos found';

  @override
  String get singInwelcom => 'Welcome Back';

  @override
  String get singInwelcom1 => 'Sign Up';

  @override
  String get singInwelcom2 => 'Don\'t have an account?';

  @override
  String get singUpwelcom => 'Hi,';

  @override
  String get singUpwelcom1 => 'Welcome to our photo app';

  @override
  String get singUpwelcom2 => 'Join Now';

  @override
  String get singUpwelcom3 => 'Name';

  @override
  String get singUpwelcom4 => 'Age';

  @override
  String get singUpwelcom5 => 'Email';

  @override
  String get singUpwelcom6 => 'Password';

  @override
  String get singUpwelcom7 => 'Already have an account?';

  @override
  String get singUpwelcom8 => 'Start now';

  @override
  String get singUpwelcom9 => 'Continue with Google';

  @override
  String get enterAge => 'Please enter your age';

  @override
  String get enternumAge => 'Age must be a number';

  @override
  String get enterName => 'Please enter your name';

  @override
  String welcomeUser(Object name) {
    return 'Welcome $name';
  }

  @override
  String get error => 'Error';

  @override
  String get errornumPhone => 'Please enter your phone number';

  @override
  String get continueButton => 'Continue';

  @override
  String get internetconnect => '️⚠️ No internet connection';

  @override
  String get internetmessage => 'Make sure you\'re connected to Wi-Fi or mobile data';

  @override
  String get internettryagain => 'Try again';

  @override
  String get completeyourProfile => 'Complete your profile';

  @override
  String get nouserfound => 'No user found';

  @override
  String get welcomeBack => 'Welcome back 👋';

  @override
  String get googleFailed => 'Google Sign-In Failed';

  @override
  String get chooseProPic => 'Choose Profile Picture';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get myFav => 'My Favorites';

  @override
  String get logOut => 'LogOut';
}
