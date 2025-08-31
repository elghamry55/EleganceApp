import 'package:app1/feature/home/view/screen/StartHome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Splashhome extends StatefulWidget {
  const Splashhome({super.key});

  @override
  State<Splashhome> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<Splashhome> {
  na() {
    Future.delayed(
      Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Starthome()),
      ),
    );
  }

  @override
  void initState() {
    na();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                  Icons.brush, size: 150, color: Color(0xFF6F4E37),
              ),
              SizedBox(height: 20,),
              Text(
                "Elegance",
                style: TextStyle(
                  fontSize: 35,
                  color: Color(0xFF6F4E37),
                  fontWeight: FontWeight.w700,
                ),
              ),  
              SizedBox(height: 20,),
              SpinKitWave(
                size: 50,
                color: Color(0xFF6F4E37),
              )
            ],
          ),
        ),
      ),
    );
  }
}
