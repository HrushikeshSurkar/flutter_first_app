import 'package:flutter/material.dart';
import 'package:new_app_test/data/notifiers.dart';
import 'package:new_app_test/views/pages/home_page.dart';
import 'package:new_app_test/views/pages/profile_page.dart';
import 'package:new_app_test/views/widgets/navbar_widget.dart';

class WidgetTree extends StatefulWidget {
  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  List<Widget> pages = [const HomePage(), const ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text('My First App'))),
      body: ValueListenableBuilder(
        valueListenable: selectedValueNotifier,
        builder: (context, selectedValue, child) {
          return pages.elementAt(selectedValue);
        },
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
