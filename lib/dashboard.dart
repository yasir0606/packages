import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:packages/calls.dart';
import 'package:packages/chat.dart';
import 'package:packages/community.dart';
import 'package:packages/updates.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<Widget> pages = [Chat(), Updates(), Calls(), Community()];
  List<Color> color = [Colors.blue, Colors.green, Colors.yellow, Colors.red];
  int currentindex = 0;
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        onPageChanged: (v) {
          setState(() {
            currentindex = v;
          });
        },
        controller: pageController,
        itemCount: pages.length,
        itemBuilder: (BuildContext context, int index) {
          return pages[index];
        },
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: currentindex,

        backgroundColor: color[currentindex],
        items: [
          CurvedNavigationBarItem(child: Icon(Icons.chat), label: 'chat'),
          CurvedNavigationBarItem(child: Icon(Icons.update), label: 'updates'),
          CurvedNavigationBarItem(child: Icon(Icons.call), label: 'call'),
          CurvedNavigationBarItem(
            child: Icon(Icons.people),
            label: 'community',
          ),
        ],
        onTap: (index) {
          currentindex = index;
          setState(() {});
          pageController.animateToPage(
            currentindex,
            duration: Duration(seconds: 1),
            curve: Curves.easeIn,
          );
          // Handle button tap
        },
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: currentindex,
      //   onTap: (index) {
      //     currentindex = index;
      //     setState(() {});
      //   },
      //   backgroundColor: Colors.blue,
      //   type: BottomNavigationBarType.fixed,
      //   selectedItemColor: Colors.white,
      //   unselectedItemColor: Colors.white38,
      //   selectedLabelStyle: TextStyle(
      //     fontSize: 14,
      //     fontWeight: FontWeight.w800,
      //   ),
      //   unselectedLabelStyle: TextStyle(fontSize: 12),
      //   items: [
      //     BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chat"),
      //     BottomNavigationBarItem(icon: Icon(Icons.update), label: "update"),
      //     BottomNavigationBarItem(icon: Icon(Icons.call), label: "call"),
      //     BottomNavigationBarItem(icon: Icon(Icons.people), label: "community"),
      //   ],
      // ),
    );
  }
}
