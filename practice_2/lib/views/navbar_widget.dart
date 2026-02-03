import 'package:flutter/material.dart';

import '../states/pages_notifier.dart';
import 'pages/home_page.dart';
import 'pages/settings_page.dart';

class BottomNavbar extends StatelessWidget {
  const BottomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> pagesList = [HomePage(), SettingsPage()];

    return ValueListenableBuilder(
      valueListenable: indexPageNotifier,
      builder: (context, int indexPage, child) {
        return Scaffold(
          body: pagesList.elementAt(indexPage),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: indexPage,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
            onTap: (value) {
              indexPageNotifier.value = value;
            },
          ),
        );
      },
    );
  }
}
