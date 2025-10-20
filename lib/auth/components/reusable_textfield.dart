import 'package:flutter/material.dart';
import 'package:livraison_mht/loading.dart';
import 'package:livraison_mht/services/auth_service.dart';

class ReusableTextField extends StatelessWidget {
  final String labelText;
  final bool obscureText;
  final TextEditingController controller;

  const ReusableTextField({
    Key? key,
    required this.labelText,
    this.obscureText = false,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator:(value) => value!.isEmpty?"Champ $labelText est obligatoire":null,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: Colors.black),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.redAccent),
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      style: TextStyle(color: Colors.black),
    );
  }
}

Future<void> confirmeLogout(BuildContext context) async {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Confirmation"),
        content: Text("Voulez-vous vous deconnecter ?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, 'Non');
            },
            child: const Text('Non'),
          ),
          TextButton(
            onPressed: () async {
              logout().then(
                (value) => {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => LoadingPage()),
                    (route) => false,
                  ),
                },
              );
              Navigator.pop(context, 'Oui');
            },
            child: const Text('Oui'),
          ),
        ],
      );
    },
  );
}