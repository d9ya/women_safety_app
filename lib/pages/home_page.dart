
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/pages/bottom_pages/home_dashboard_page.dart';
import 'package:womens_safety_app/pages/bottom_pages/map_page.dart';
import 'package:womens_safety_app/pages/bottom_pages/contacts_page.dart';
import 'package:womens_safety_app/pages/bottom_pages/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _bottomScreens = const [
    HomeDashboard(),
    MapPage(),
    ContactsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F7FC),

      // Bottom navigation pages
      body: IndexedStack(
        index: _selectedIndex,
        children: _bottomScreens,
      ),

      // Custom coloured bottom navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEDE7F6),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4527A0).withOpacity(0.12),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),

          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,

            backgroundColor: const Color(0xFFEDE7F6),
            elevation: 0,

            selectedItemColor: const Color(0xFF4527A0),
            unselectedItemColor: const Color(0xFF9185A8),

            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),

            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),

            iconSize: 25,

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.map_outlined),
                activeIcon: Icon(Icons.map_rounded),
                label: 'Map',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.people_outline_rounded),
                activeIcon: Icon(Icons.people_rounded),
                label: 'Contacts',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded),
                activeIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],

            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
