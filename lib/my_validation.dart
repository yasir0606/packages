import 'package:flutter/material.dart';

class MyValidation extends StatefulWidget {
  const MyValidation({super.key});

  @override
  State<MyValidation> createState() => _MyValidationState();
}

class _MyValidationState extends State<MyValidation> {
  TextEditingController pass = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: formkey,
          child: Column(
            children: [
              TextFormField(
                validator: (v) => validatepass(v),
                controller: pass,
                onTap: () {},
                onChanged: (v) {},
                onFieldSubmitted: (v) {},
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  hintText: "Password",
                  labelText: "Password",
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  if (formkey.currentState!.validate()) {}
                },
                child: Text("validate"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? validatepass(String? v) {
    RegExp capital = RegExp(r'^(?=.*[A-Z]).+$');
    RegExp small = RegExp(r'^(?=.*[a-z]).+$');
    RegExp numbers = RegExp(r'^(?=.*[0-9]).+$');
    RegExp special = RegExp(r'^(?=.[@#%.,]).+$');
    if (v!.isEmpty || v == null) {
      return "please enter password";
    } else if (v.length < 8) {
      return "Minimum 8 letters needed";
    } else if (!capital.hasMatch(v)) {
      return "Must have Upper case";
    } else if (!small.hasMatch(v)) {
      return "Must have lower case";
    } else if (!numbers.hasMatch(v)) {
      return "Must have number ";
    } else if (!special.hasMatch(v)) {
      return "Must have Special Char";
    } else {
      return null;
    }
  }
}
