import 'package:flutter/material.dart';

Color whiteC = Colors.white;
Color bgp = Colors.red.shade50;
Color greenC = Colors.green.shade600;
Color orangeC = Colors.orange.shade300;
Color warningC = Colors.orange.shade600;
Color dangerC = Colors.red.shade600;
Color darkT = Colors.black;

Text title(String label,{Color color=Colors.black }) {
  return Text(
    label,
    style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold),
    textAlign: TextAlign.center,
  );
}
Text valueTitle(String label,Color tColor) {
  return Text(
    label,
    style: TextStyle(color: tColor, fontSize: 18, fontWeight: FontWeight.bold),
    textAlign: TextAlign.center,
  );
}
