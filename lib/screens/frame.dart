import 'package:material_ui/material_ui.dart';
import 'package:shri_siddhivinayak_temple_app/screens/dashboard/change_aarti_overview_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/dashboard/dashboard_overview_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/profile/setting_screen.dart';

class AppFrame extends StatefulWidget {
  const AppFrame({super.key});

  @override
  State<AppFrame> createState() => _AppFrameState();
}

class _AppFrameState extends State<AppFrame> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
    DashboardOverviewScreen(),
    ChangeAartiOverviewScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Dashboard'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Change Aarti',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}
