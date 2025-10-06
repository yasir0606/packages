import 'package:flutter/material.dart';
import 'package:packages/my_photo_view.dart';
import 'package:photo_viewer/photo_viewer.dart';

class MyPhotoView extends StatefulWidget {
  const MyPhotoView({super.key});

  @override
  State<MyPhotoView> createState() => _MyPhotoViewerState();
}

class _MyPhotoViewerState extends State<MyPhotoView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoViewerImage(imageUrl: "assets/images/image.png"),
    );
  }
}
