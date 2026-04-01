import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/notifier.dart';
import 'package:flutter_application_2/services/auth_service.dart';
import 'package:flutter_application_2/views/pages/home_page.dart';
import 'package:flutter_application_2/views/pages/practice_page.dart';
import 'package:flutter_application_2/views/pages/profile_page.dart';
import 'package:flutter_application_2/views/pages/settings_page.dart';
import 'package:flutter_application_2/views/pages/measurements_page.dart';
import 'package:flutter_application_2/views/pages/style_selection_page.dart';
import 'package:flutter_application_2/views/widgets/navbar_widgets.dart';


List<Widget> pages = [
  HomePage(),
  MeasurementsPage(),
  StyleSelectionPage(),
];

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  final AuthService _authService = AuthService();

  void _logout() async {
    await _authService.signOut();
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TailorMe'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              isDarkModeNotifier.value = !isDarkModeNotifier.value;
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkModeNotifier,
              builder: (context, isDarkMode, child) {
                return Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode);
              },
            ),
          ),
          // IconButton(
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) {
          //           return OtherPracticePage(
          //             title: 'OtherPracticePage',
                      
          //           );
          //         },
          //       ),
          //     );
          //   },
          //   icon: Icon(Icons.work),
          // ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsPage(
                      title: 'Settings',
                      
                    );
                  },
                ),
              );
            },
            icon: Icon(Icons.settings),
          ),
          IconButton(
            onPressed: _logout,
            icon: Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, selectedPage, child) {
          return pages.elementAt(selectedPage);
        },
      ),
      
      bottomNavigationBar: NavBarWidget(),
    );
  }
}
