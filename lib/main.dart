import 'package:flutter/material.dart';

// Import views
import 'views/dashboard_material.dart';
import 'views/dashboard_cupertino.dart';
import 'views/second_activity.dart';

// Import services
import 'services/service_manager.dart';

void main() {
  runApp(const PetCareApp());
}

class PetCareApp extends StatelessWidget {
  const PetCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Care Service',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  HomePage({super.key});

  final ServiceManager serviceManager = ServiceManager();

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardMaterial(serviceManager: widget.serviceManager),
      DashboardCupertino(serviceManager: widget.serviceManager),
      const SecondActivity(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_iphone),
            label: "About Us",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
