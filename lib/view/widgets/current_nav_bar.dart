import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:web_app_photo/view/screens/favorites/favorite_view.dart';
import 'package:web_app_photo/view/screens/home/home_view.dart';
import '../screens/profile/profile_view.dart';


class CurrentNavBar extends StatefulWidget {
  const CurrentNavBar({super.key});

  @override
  State<CurrentNavBar> createState() => _CurrentNavBarState();
}

class _CurrentNavBarState extends State<CurrentNavBar> {
  late List<Widget> pages;
  late HomeView Home;
  late FavoriteView favorite;
  late ProfileView profile;
  int currentTabIndex=0;

  @override
  void initState() {
    Home = HomeView();
    favorite= FavoriteView();
    profile= ProfileView();
    pages= [Home,favorite,profile];

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 75,
        backgroundColor: isDark ? Colors.black : Colors.white,
        color: isDark ? Colors.blue[900]! : Colors.blueAccent,

        // backgroundColor: Colors.white,
       // color: Colors.blueAccent,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index){
          setState(() {
            currentTabIndex=index;
          });
        },
        items: [
          Icon(Icons.home_outlined,color: Colors.white,size: 38,),
          Icon(Icons.favorite_border,color: Colors.white,size: 38,),
          Icon(Icons.person_outline,color: Colors.white,size: 38,),
        ],),
      body: pages[currentTabIndex],
    );
  }
}