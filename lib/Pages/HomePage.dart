import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store_ui_tutorial/Animation/FadeAnimation.dart';
import 'package:nike_store_ui_tutorial/Models/ShoeModel.dart';
import 'package:nike_store_ui_tutorial/Pages/HomeScreen.dart';
import 'package:nike_store_ui_tutorial/Pages/OrderScreen.dart';
import 'package:nike_store_ui_tutorial/Pages/Profile.dart';
import 'package:nike_store_ui_tutorial/Utils/AppConstantsColor.dart';
import '../Data/DummyData.dart';
import '../Themes/AppTheme.dart';

class HomePage extends StatefulWidget {
  HomePage();
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Widget> _page = [HomeScreen(), OrderScreen(), Profile()];
  int selectedPage = 0;

  void SelectedPage(int index) {
    setState(() {
      selectedPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _page[selectedPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedPage,
        onTap: (index) {
          SelectedPage(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: '',
          ),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.shopping_cart), label: ''),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person), label: ''),
        ],
      ),
    );
  }
}
