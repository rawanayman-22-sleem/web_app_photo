import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constant.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/Current_nav_bar.dart';

class SplashBody extends StatefulWidget {
  const SplashBody({super.key});

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody> with SingleTickerProviderStateMixin{

  AnimationController? animationController;
  Animation<double>? fadingAnimation;
  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive); //Full Screen

    Future.delayed(Duration(seconds: 4), () {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => const CurrentNavBar(),
      ));
    });
    animationController = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    fadingAnimation= Tween<double>(begin: .2, end: 1 ).animate(animationController!);
    animationController!.repeat(reverse: true);
  }

  @override
  void dispose(){
    animationController!.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        //width: double.infinity,
        decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent,Colors.blue],
              begin: Alignment.topCenter,
              // end: Alignment.topRight
            )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            FadeTransition(
              opacity: fadingAnimation!,
              child:  Center(
                child: Text(  AppLocalizations.of(context)!.splash,
               // Text( "Your Favorite Photos",
                  style: TextStyle(color: Colors.white, letterSpacing: 20,
                        fontSize: 35,fontWeight: FontWeight.bold
                    ),),
              ),
            ),

            const Spacer(),
            Image.asset(splashImage),
          ],
        ),
      ),
    );
  }
}
