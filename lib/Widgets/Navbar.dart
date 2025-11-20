import 'package:flutter/material.dart';

class MyNavbar extends StatefulWidget {
  MyNavbar(this.page);
  int page;

  @override
  State<MyNavbar> createState() => _MyNavbarState();
}

class _MyNavbarState extends State<MyNavbar> {
  getpage(index) {
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/homepage');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/mobil');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/profileOwner');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey.shade400,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontSize: 12),
      unselectedLabelStyle: TextStyle(fontSize: 12),
      showUnselectedLabels: true,
      currentIndex: widget.page,
      onTap: getpage,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: 'Home Page'), // BottomNavigationBarItem4
        BottomNavigationBarItem(icon: Icon(Icons.directions_car_filled_outlined), label: 'Mobil'),
        BottomNavigationBarItem(icon: Icon(Icons.person_2_outlined), label: 'Profile'),
      ],
    );
  }
}
