import 'package:flutter/material.dart';

class MyDataTable extends StatefulWidget {
  const MyDataTable({super.key});

  @override
  State<MyDataTable> createState() => _MyDataTableState();
}

class _MyDataTableState extends State<MyDataTable> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: DataTable(
          border: TableBorder.all(),
          columns: [
            DataColumn(label: Text("ID")),
            DataColumn(label: Text("NAME")),
            DataColumn(label: Text("AMOUNT")),
          ],
          rows: [
            DataRow(
              cells: [
                DataCell(Text("1")),
                DataCell(Text("iphone 17")),
                DataCell(Text("82900")),
              ],
            ),
            DataRow(
              cells: [
                DataCell(Text("1")),
                DataCell(Text("iphone 17 pro")),
                DataCell(Text("115000")),
              ],
            ),
            DataRow(
              cells: [
                DataCell(Text("1")),
                DataCell(Text("iphone 17 pro max")),
                DataCell(Text("145000")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
