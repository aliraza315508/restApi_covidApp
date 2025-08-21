import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart' ;
import 'package:restapi_covid_app/world_states_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with
TickerProviderStateMixin{

  late final AnimationController _controller =
  AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this)..repeat() ;

  @override void initState() {
    // TODO: implement initState
    super.initState();

    Timer(
      const Duration(seconds: 5) ,
        () => Navigator.push(context, MaterialPageRoute
          (builder: (context) => const WorldStatesScreen()))
    ) ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center ,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
               AnimatedBuilder(animation: _controller,
                   child: const SizedBox(
                     width: 200,
                     height: 200,
                     child: Center(
                       child: Image(
                           image: AssetImage("assets/images/virus.png")),
                     ),
                   ),
                   builder: (BuildContext context , Widget? child){
                 return Transform.rotate(
                   angle: _controller.value*2.0*pi,
                   child: child,
                 ) ;
                   }) ,
            SizedBox(height: MediaQuery.of(context).size.width* .08) ,
            const Align(
              alignment: Alignment.center,
              child: Text("Covid-19\nTracker App" , style:
                TextStyle(
                  fontWeight: FontWeight.bold ,
                  fontSize: 25,
                  color: Colors.white
                ),
              textAlign: TextAlign.center,),
            )
          ],
        ),
      ),
    );
  }
}
