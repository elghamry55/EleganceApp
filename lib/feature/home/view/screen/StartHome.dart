import 'package:app1/feature/home/view/screen/HomeScreen.dart';
import 'package:app1/feature/home/view/screen/pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Starthome extends StatelessWidget {
  const Starthome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFC8A43D), Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Elegance",
                style: TextStyle(
                  fontSize: 40,
                  color: Color(0xFF6F4E37),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Discover the best makeup and perfumes at exclusive prices",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 35),
              CircleAvatar(
                radius: 120,
                backgroundImage: AssetImage("assets/images/img_1.png"),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.circle, size: 8, color: Color(0xFF9B7A1A)),
                  SizedBox(width: 4),
                  Icon(Icons.circle, size: 8, color: Color(0xFFD4AF37)),
                  SizedBox(width: 4),
                  Icon(Icons.circle, size: 8, color: Color(0xFFD4AF37)),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(50),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Pages()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6F4E37),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Let’s Go",
                      style: TextStyle(
                        fontSize: 25,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  }
}
