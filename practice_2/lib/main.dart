import 'package:flutter/material.dart';

import 'views/navbar_widget.dart';
import 'states/pages_notifier.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeModeNotifier,
      builder: (context, isDark, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "belajar state dasar",
          theme: ThemeData(brightness: isDark ? .dark : .light),
          home: BottomNavbar(),
        );
      },
    );
  }
}
