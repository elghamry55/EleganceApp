import 'package:app1/feature/home/view/screen/HomeScreen.dart';
import 'package:app1/feature/home/view/screen/StartHome.dart';
import 'package:app1/feature/home/view/screen/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Pages extends StatefulWidget {
  Pages({super.key});

  @override
  State<Pages> createState() => _PagesState();
}

class _PagesState extends State<Pages> {
  List<Widget> page = [
    Homescreen(),
    Profile()
  ];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [Icon(Icons.notifications_none_outlined, size: 35)],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage("assets/images/img.png"),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Welcome",
                    style: TextStyle(
                      color: Color(0xFF6F4E37),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Luxury Makeup & Perfumes",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Color(0xFF9B7A1A)),
              title: const Text("Home"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.shopping_bag, color: Color(0xFF9B7A1A)),
              title: const Text("Products"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.favorite, color: Color(0xFF9B7A1A)),
              title: const Text("Wishlist"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, color: Color(0xFF9B7A1A)),
              title: const Text("Cart"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.person, color: Color(0xFF9B7A1A)),
              title: const Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Starthome()),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFFF8BBD0),
        child: Icon(Icons.search, color: Colors.white, size: 30),
        elevation: 8,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          currentIndex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, size: 30, color: Color(0xFF6F4E37)),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 30, color: Color(0xFF6F4E37)),
            label: "Profile",
          ),
        ],
      ),
      body: page[currentIndex],
    );
  }
}
