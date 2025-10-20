import 'dart:convert';

import 'package:livraison_mht/services/response_api.dart';
import 'package:http/http.dart' as http;
import 'package:livraison_mht/services/store_session.dart';
import 'package:livraison_mht/services/url_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ApiResponse> login(String email, String password) async {
  ApiResponse returnApi = ApiResponse();

  try {
    final response = await http.post(
      Uri.parse(loginURL),
      headers: {'Accept': 'application/json'},
      body: {'email': email, "password": password},
    );
   // print(response.body);
    if (response.statusCode == 200) {
      returnApi.data = jsonDecode(response.body)['message'];
      await storeUserSession(jsonDecode(response.body)['livreur']);
    } else {
      returnApi.error = jsonDecode(response.body)['message'];
    }
  } catch (e) {
    print(e.toString());
    returnApi.error = e.toString();
  }

  return returnApi;
}

/* 
Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => DashboardPage()),
                    );
 */
Future<ApiResponse> dashboardDatas() async {
  ApiResponse returnApi = ApiResponse();

  try {
    final response = await http.post(
      Uri.parse(dashboardURL),
      headers: {'Accept': 'application/json'},
      body: {'livreur_id': (await livreurId()).toString()},
    );

    if (response.statusCode == 200) {
      returnApi.data = jsonDecode(response.body)['datas'];
    } else {
      returnApi.error = response.statusCode;
    }
  } catch (e) {
    print(e.toString());
    returnApi.error = e.toString();
  }

  return returnApi;
}

//detail commande
Future<ApiResponse> detailCommande(int commandeId) async {
  ApiResponse returnApi = ApiResponse();

  try {
    final response = await http.post(
      Uri.parse("$commandeByIDURL/$commandeId"),
      headers: {'Accept': 'application/json'},
      body: {'livreur_id': (await livreurId()).toString()},
    );

    if (response.statusCode == 200) {
      returnApi.data = jsonDecode(response.body)['datas'];
    } else {
      returnApi.error = response.statusCode;
    }
  } catch (e) {
    print(e.toString());
    returnApi.error = e.toString();
  }

  return returnApi;
}

//
Future<ApiResponse> changeStatutLivraison(
  int livraisonId,
  String statut,
) async {
  ApiResponse returnApi = ApiResponse();
  try {
    final response = await http.post(
      Uri.parse("$commandeChangeStatutURL/$livraisonId"),
      headers: {'Accept': 'application/json'},
      body: {'livreur_id': (await livreurId()).toString(), "statut": statut},
    );
   // print(response.body);
    if (response.statusCode == 200) {
      returnApi.data = jsonDecode(response.body)['statut'];
    } else {
      returnApi.error = response.statusCode;
    }
  } catch (e) {
    print(e.toString());
    returnApi.error = e.toString();
  }

  return returnApi;
}

//
Future<ApiResponse> commandeIndex(String statut,String search
) async {
  ApiResponse returnApi = ApiResponse();
  try {
    final response = await http.post(
      Uri.parse(commandeIndexURL),
      headers: {'Accept': 'application/json'},
      body: {'livreur_id': (await livreurId()).toString(),"statut":statut,"search":search},
    );
   // print(response.body);
    if (response.statusCode == 200) {
      returnApi.data = jsonDecode(response.body)['commandes'];
    } else {
      returnApi.error = response.statusCode;
    }
  } catch (e) {
    print(e.toString());
    returnApi.error = e.toString();
  }

  return returnApi;
}
//
Future<bool> logout() async {
  SharedPreferences pref = await SharedPreferences.getInstance();
  var istoken = await pref.remove("livreur");
  return istoken;
}
