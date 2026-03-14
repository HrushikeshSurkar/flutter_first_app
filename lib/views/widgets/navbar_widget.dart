import 'package:flutter/material.dart';
import 'package:new_app_test/data/notifiers.dart';

class NavbarWidget extends StatefulWidget {
  @override
  State<NavbarWidget> createState() => _NavbarWidgetState();
}

class _NavbarWidgetState extends State<NavbarWidget> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedValueNotifier,
      builder: (context, selectedValue, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: "Home"),
            NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
          ],
          onDestinationSelected: (value) {
            selectedValueNotifier.value = value;
          },
          selectedIndex: selectedValue,
        );
      },
    );
  }
}
