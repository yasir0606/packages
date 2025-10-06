import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:packages/mystaggerd.dart';

class Staggerd2 extends StatefulWidget {
  const Staggerd2({super.key});

  @override
  State<Staggerd2> createState() => _Staggerd2State();
}

class _Staggerd2State extends State<Staggerd2> {
  List<String> images = [
    'https://thumbs.dreamstime.com/b/beautiful-rain-forest-ang-ka-nature-trail-doi-inthanon-national-park-thailand-36703721.jpg',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MasonryGridView.count(
        crossAxisCount: 4,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        itemCount: images.length,

        itemBuilder: (context, index) {
          return Tile(
            index: index,
            extent: (index % 5 + 1) * 100,
            url: images[index],
          );
        },
      ),
    );
  }
}

class Tile extends StatelessWidget {
  int index;
  double extent;
  String url;
  Tile({
    super.key,
    required this.index,
    required this.extent,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: extent,
      child: Center(child: Image.network(url)),
    );
  }
}
