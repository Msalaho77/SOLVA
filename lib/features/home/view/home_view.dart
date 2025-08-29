import 'package:flutter/material.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/main_models/tab_item.dart';
import 'package:solva/main_widgets/custom_bottom_navigation_bar.dart';

class Page1 extends StatelessWidget { const Page1({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Home Page")); }
class Page2 extends StatelessWidget { const Page2({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Academy Page")); }
class Page3 extends StatelessWidget { const Page3({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Content Page")); }
class Page4 extends StatelessWidget { const Page4({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Profile Page")); }

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    Page1(),
    Page2(),
    Page3(),
    Page4(),
  ];

  final List<TabItem> _tabItems = [
    TabItem(label: "Home", iconPath: Constants.getSvg("home"),),
    TabItem(iconPath: Constants.getSvg("academy"), label: "Academy"),
    TabItem(iconPath: Constants.getSvg("teacher"), label: "Content"),
    TabItem(iconPath: Constants.getSvg("profile"), label: "Profile"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F7),
      body: Stack(
        children: [
          Center(child: Text("Home Page Content")),
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              selectedIndex: _selectedIndex,
              tabItems: _tabItems,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}