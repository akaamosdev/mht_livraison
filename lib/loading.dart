import 'package:flutter/material.dart';
import 'package:livraison_mht/auth/login_page.dart';
import 'package:livraison_mht/dashboard/dashboard_page.dart';
import 'package:livraison_mht/services/store_session.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  void loadData() async {
    var isLivreur = await livreurId();
    if (isLivreur == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (builder) => LoginPage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (builder) => DashboardPage()),
      );
    }
  }
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
