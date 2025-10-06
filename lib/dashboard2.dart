// import 'package:convex_bottom_bar_renew/convex_bottom_bar_renew.dart';
// import 'package:flutter/material.dart';
// import 'package:packages/calls.dart';
// import 'package:packages/chat.dart';
// import 'package:packages/community.dart';
// import 'package:packages/updates.dart';

// class Dashboard2 extends StatefulWidget {
//   const Dashboard2({super.key});

//   @override
//   State<Dashboard2> createState() => _Dashboard2State();
// }

// class _Dashboard2State extends State<Dashboard2> {
//   int currentIndex = 0;
//   List<Widget> pages = [Chat(), Updates(), Calls(), Community()];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: pages[currentIndex],
//       bottomNavigationBar: ConvexAppBar(
//         initialActiveIndex: currentIndex,
//         color: Colors.red,
//         activeColor: Colors.yellow,
//         backgroundColor: Colors.purple,
//         style: TabStyle.react,
//         items: [
//           TabItem(icon: Icons.home, title: 'chat'),
//           TabItem(icon: Icons.home, title: 'update'),
//           TabItem(icon: Icons.home, title: 'call'),
//           TabItem(icon: Icons.home, title: 'update'),
//         ],
//       ),
//     );
//   }
// }
