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
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 75,
        backgroundColor: Colors.white,
        color: Colors.blueAccent,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index){
          setState(() {
            currentTabIndex=index;
          });
        },
        items: [
          Icon(Icons.home_outlined,color: Colors.white,size: 38,),
          Icon(Icons.favorite_border,color: Colors.white,size: 38,),
          Icon(Icons.person,color: Colors.white,size: 38,),
        ],),
      body: pages[currentTabIndex],
    );
  }
}


// class NavBar extends StatefulWidget {
//   const NavBar({super.key});
//
//   @override
//   State<NavBar> createState() => _NavBarState();
// }
//
// class _NavBarState extends State<NavBar> {
//   int _selectedIndex = 0;
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final List<Widget> _screens = [
//       HomeView(),
//       FavoriteView(),
//     ];
//
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: _selectedIndex,
//         onDestinationSelected: _onItemTapped,
//         backgroundColor: Colors.white,
//         indicatorColor: Colors.blueAccent,
//         destinations:  [
//           NavigationDestination(
//             icon: Icon(Icons.home, color: Colors.lightBlue),
//             selectedIcon: Icon(Icons.home_outlined, color: Colors.white),
//             label: 'Home',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.favorite, color: Colors.red),
//             selectedIcon: Icon(Icons.favorite_border, color: Colors.white),
//             label: 'Favorits',
//           ),
//         ],
//       ),
//     );
//   }
// }
