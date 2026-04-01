import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/notifier.dart';

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            // NavigationDestination(
            //   icon: Icon(Icons.person),
            //   label: 'Profile',
            // ),
            // NavigationDestination(
            //   icon: Icon(Icons.pageview),
            //   label: 'Practice',
            // ),
            NavigationDestination(
              icon: Icon(Icons.straighten),
              label: 'Measurements',
            ),
            NavigationDestination(
              icon: Icon(Icons.palette),
              label: 'Styles',
            ),
          ],
          onDestinationSelected: (int value) {
            selectedPageNotifier.value = value;
          },
          selectedIndex: selectedPage,
        );
      },
    );
  }
}
