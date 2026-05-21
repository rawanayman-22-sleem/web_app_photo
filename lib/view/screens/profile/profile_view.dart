import 'package:flutter/material.dart';
import 'package:web_app_photo/view/screens/profile/profile_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      // backgroundColor: Colors.white,
      body: ProfileBody(),
    );
  }
}
