import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void>storeUserSession(Map<String,dynamic> livreur)async{
  SharedPreferences pref = await SharedPreferences.getInstance();
  pref.setStringList("livreur", [
    livreur['id'].toString(),
    livreur['nom'],
    livreur['prenoms'],
    livreur['phone'],
    livreur['email'],
    livreur['boutique_id'].toString(),
  ]);
}
Future<String?>livreurId()async{
 SharedPreferences pref = await SharedPreferences.getInstance();
 var livreur= pref.getStringList("livreur");
 if (livreur==null) {
   return null;
 }
 return livreur[0];
}

Future<String>livreurName()async{
 SharedPreferences pref = await SharedPreferences.getInstance();
 var livreur= pref.getStringList("livreur");
 return "${livreur![1]} ${livreur[2]}";
}
void msgScalfold(String message,BuildContext context){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
void navigation(BuildContext context,dynamic page)async{
  Navigator.of(context).push(MaterialPageRoute(builder: (builder)=>page));
}