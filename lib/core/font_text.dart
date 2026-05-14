import 'package:flutter/material.dart';


class AppWidget {

  static TextStyle titelApp(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.white,
      fontSize: isTablet ? 140: 70,
      fontWeight: FontWeight.bold,
    );
  }
  static TextStyle boldTextFeildStyleF(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.blue,
      fontSize: isTablet ? 40 : 30,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle smallText(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.blue,
      fontSize: isTablet ? 22 : 18,
      fontWeight: FontWeight.bold,
    );
  }


  static TextStyle textBlack(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.black54,
      fontSize: isTablet ? 30 : 16,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle smallTextFeildStyleF(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.lightBlue,
      fontSize: isTablet ? 22 : 20,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle BigBlacktext(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.black,
      fontSize: isTablet ? 40 : 30,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle textDeepGreen(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.green,
      fontSize: isTablet ? 40 : 30,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle whiteText(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.white,
      fontSize: isTablet ? 28 : 22,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle bigwhiteText(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .shortestSide;
    final isTablet = width >= 600;

    return TextStyle(
      color: Colors.white,
      fontSize: isTablet ? 40 : 30,
      fontWeight: FontWeight.w700,
    );
  }
}