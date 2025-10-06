import 'package:flutter/material.dart';
import 'package:packages/dashboard.dart';
import 'package:packages/my_data_table.dart';
import 'package:packages/my_photo_view.dart';
import 'package:packages/my_table.dart';
import 'package:packages/myrating_bar.dart';

import 'package:packages/mysearch.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyPhotoView(), debugShowCheckedModeBanner: false);
  }
}
