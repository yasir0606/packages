import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class Staggerd3 extends StatefulWidget {
  const Staggerd3({super.key});

  @override
  State<Staggerd3> createState() => _Staggerd3State();
}

class _Staggerd3State extends State<Staggerd3> {
  List<String> images = [
    "https://images.ottplay.com/images/tovino-thomas-pic-credit-anwar-pattambi-1701853083.jpg?impolicy=ottplay-20210210&width=1200&height=675",
    "https://tse4.mm.bing.net/th/id/OIP.l4JaD-5LEPe-y4QiR_FjdgAAAA?w=300&h=297&rs=1&pid=ImgDetMain&o=7&rm=3",
    "https://tse4.mm.bing.net/th/id/OIP.l4JaD-5LEPe-y4QiR_FjdgAAAA?w=300&h=297&rs=1&pid=ImgDetMain&o=7&rm=3",
    "https://images.ottplay.com/images/tovino-thomas-pic-credit-anwar-pattambi-1701853083.jpg?impolicy=ottplay-20210210&width=1200&height=675",
    "https://tse4.mm.bing.net/th/id/OIP.l4JaD-5LEPe-y4QiR_FjdgAAAA?w=300&h=297&rs=1&pid=ImgDetMain&o=7&rm=3",
    "https://tse4.mm.bing.net/th/id/OIP.l4JaD-5LEPe-y4QiR_FjdgAAAA?w=300&h=297&rs=1&pid=ImgDetMain&o=7&rm=3",
    "https://tse4.mm.bing.net/th/id/OIP.l4JaD-5LEPe-y4QiR_FjdgAAAA?w=300&h=297&rs=1&pid=ImgDetMain&o=7&rm=3",
    "https://tse4.mm.bing.net/th/id/OIP.l4JaD-5LEPe-y4QiR_FjdgAAAA?w=300&h=297&rs=1&pid=ImgDetMain&o=7&rm=3",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.custom(
        gridDelegate: SliverQuiltedGridDelegate(
          crossAxisCount: 4,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          repeatPattern: QuiltedGridRepeatPattern.inverted,
          pattern: [
            QuiltedGridTile(2, 2),
            QuiltedGridTile(1, 1),
            QuiltedGridTile(1, 1),
            QuiltedGridTile(1, 2),
          ],
        ),
        childrenDelegate: SliverChildBuilderDelegate(
          childCount: images.length,
          (context, index) => Tile(url: images[index]),
        ),
      ),
    );
  }
}

class Tile extends StatelessWidget {
  String url;
  Tile({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(child: Image.network("$url", fit: BoxFit.cover));
  }
}
