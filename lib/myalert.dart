import 'package:flutter/material.dart';

class Myalert extends StatefulWidget {
  const Myalert({super.key});

  @override
  State<Myalert> createState() => _MyalertState();
}

class _MyalertState extends State<Myalert> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              AlertDialog alertDialog = AlertDialog(
                title: Text("EXIT!!!"),
                content: Text("ARE SURE EXIT"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("YES"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("NO"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("CANCEL"),
                  ),
                ],
              );
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (BuildContext context) {
                  return alertDialog;
                },
              );
            },
            child: Text("SIMPLE ALERT"),
          ),
          ElevatedButton(
            onPressed: () {
              showTextfeildalert(context);
            },
            child: Text("textfield"),
          ),
          ElevatedButton(
            onPressed: () async {
              ConfirmAction? result = await confirmalert(context);
              print("result::${result!.name}");
            },
            child: Text("confirmalert"),
          ),
          ElevatedButton(
            onPressed: () async {
              Brand? brand = await optionAlert(context);
              print("result::${brand!.name}");
            },
            child: Text("option"),
          ),
        ],
      ),
    );
  }
}

enum ConfirmAction { Reject, Accept }

Future<ConfirmAction?> confirmalert(BuildContext context) {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => AlertDialog(
      content: Text("Sure Want to Exit??"),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(ConfirmAction.Accept);
          },
          child: Text("Accept"),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(ConfirmAction.Reject);
          },
          child: Text("Reject"),
        ),
      ],
    ),
  );
}

void showTextfeildalert(BuildContext context) {
  TextEditingController namectrl = TextEditingController();
  TextEditingController paswctrl = TextEditingController();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => AlertDialog(
      title: Text("login to continue"),
      content: Container(
        child: Column(
          children: [
            TextField(controller: namectrl),
            TextField(controller: paswctrl),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("login"),
            ),
          ],
        ),
      ),
    ),
  );
}

enum Brand { Apple, vivo, oppo, samsung, iq }

Future<Brand?> optionAlert(BuildContext context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return SimpleDialog(
        title: Text("select brand"),
        children: [
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop(Brand.Apple);
            },
            child: Text("${Brand.Apple.name}"),
          ),
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop(Brand.samsung);
            },
            child: Text("${Brand.samsung.name}"),
          ),
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop(Brand.vivo);
            },
            child: Text("${Brand.vivo.name}"),
          ),
          SimpleDialogOption(
            onPressed: () {
              Navigator.of(context).pop(Brand.iq);
            },
            child: Text("${Brand.iq.name}"),
          ),
        ],
      );
    },
  );
}
