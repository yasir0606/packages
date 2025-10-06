import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Mypicker extends StatefulWidget {
  const Mypicker({super.key});

  @override
  State<Mypicker> createState() => _MypickerState();
}

class _MypickerState extends State<Mypicker> {
  TextEditingController datectlr = TextEditingController();
  TextEditingController timectlr = TextEditingController();
  DateTime? _selecteddate;
  String? formated;
  Future<void> pickdate() async {
    _selecteddate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1998),
      lastDate: DateTime(2100),
    );
    if (_selecteddate != null) {
      formated = DateFormat('dd/MM/yyyy').format(_selecteddate!);
      setState(() {
        datectlr.text = formated!;
      });
    }
  }

  TimeOfDay? _selectedtime;
  Future<void> picktime() async {
    _selectedtime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (_selectedtime != null) {
      setState(() {
        timectlr.text = "${_selectedtime!.hour}:${_selectedtime!.minute}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MY PICKER")),
      body: Column(
        children: [
          TextField(
            controller: datectlr,
            readOnly: true,
            onTap: () {
              pickdate();
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "pic date",
            ),
          ),
          SizedBox(height: 4),
          TextField(
            controller: timectlr,
            readOnly: true,
            onTap: () {
              picktime();
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "pic time",
            ),
          ),
        ],
      ),
    );
  }
}
