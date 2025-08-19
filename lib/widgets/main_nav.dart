
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screens/notifications.dart';
import '../screens/show_result_screen.dart';
import '../screens/student_dash_board.dart';
import 'custom_nav_bar.dart';


class MainNav extends StatelessWidget {
  MainNav({Key? key}) : super(key: key);

  final RxInt selectedIndex = 0.obs;

  final List<Widget> screens = [
    StudentDashBoard(),
    Notifications(),
ShowResultScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: screens[selectedIndex.value],
      bottomNavigationBar: CustomNavBar(
        selectedIndex: selectedIndex.value,
        onItemTapped: (int index) {
          selectedIndex.value = index;
        },
      ),
    ));
  }
}
