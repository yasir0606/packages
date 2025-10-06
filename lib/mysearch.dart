import 'package:flutter/material.dart';

class Mysearch extends StatefulWidget {
  const Mysearch({super.key});

  @override
  State<Mysearch> createState() => _MysearchState();
}

class _MysearchState extends State<Mysearch> {
  List<String> names = [
    "yasir",
    "alif",
    "nabeel",
    "sreejith",
    "aazim",
    "ali",
    "sulekha",
    "anas",
    "ramsy",
    "ayan",
    "ayin",
  ];
  List<String> namescopy = [];
  @override
  void initstate() {
    super.initState();
    namescopy.addAll(names);
  }

  void search(String input) {
    namescopy.clear();
    namescopy = names.where((item) {
      return item.toLowerCase().contains(input.toLowerCase().trim());
    }).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(hintText: "search..."),
              onChanged: (query) {
                search(query);
              },
            ),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemCount: namescopy.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  leading: CircleAvatar(child: Text("${namescopy[index][0]}")),
                  title: Text("${namescopy[index]}"),
                  subtitle: Text("${namescopy[index]}"),
                  trailing: Icon(Icons.call),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return Divider();
              },
            ),
          ],
        ),
      ),
    );
  }
}
