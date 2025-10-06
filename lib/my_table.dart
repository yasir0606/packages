import 'package:flutter/material.dart';

class MyTable extends StatefulWidget {
  const MyTable({super.key});

  @override
  State<MyTable> createState() => _MyTableState();
}

class _MyTableState extends State<MyTable> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Table(
        border: TableBorder.all(),
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        columnWidths: const {
          // 0: FlexColumnWidth(1),
          // 1: FlexColumnWidth(3),
          // 2: FlexColumnWidth(1),
          0: FixedColumnWidth(100),
          1: FixedColumnWidth(300),
          2: FixedColumnWidth(100),
        },
        children: [
          TableRow(
            decoration: BoxDecoration(color: Colors.green),
            children: [
              TableCell(child: Text("ID")),
              TableCell(child: Text("product name")),
              TableCell(child: Text("Amount")),
            ],
          ),
          TableRow(
            children: [
              TableCell(child: Text("1")),
              TableCell(child: Text("iphone 17")),
              TableCell(child: Text("82900")),
            ],
          ),
        ],
      ),
    );
  }
}
