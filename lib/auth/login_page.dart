import 'package:flutter/material.dart';
import 'package:livraison_mht/auth/components/reusable_textfield.dart';
import 'package:livraison_mht/dashboard/dashboard_page.dart';
import 'package:livraison_mht/services/auth_service.dart';
import 'package:livraison_mht/services/store_session.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final keyForm = GlobalKey<FormState>();
  bool loading = false;

  void loginF() async {
    setState(() {
      loading = true;
    });
    var stat = await login(_emailController.text, _passwordController.text);
    if (stat.error == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardPage()),
      );
    }else{
      msgScalfold("Email ou mot de passe incorrect", context);
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: keyForm,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /* Icon(
                  Icons.local_shipping,
                  color: Colors.red,
                  size: 100,
                ), */
                Image.asset(
                  "assets/images/logo.png",
                  fit: BoxFit.cover,
                  height: 50,
                ),
                SizedBox(height: 20),
                Text(
                  'Livraison',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 40),
                ReusableTextField(
                  labelText: 'Email',
                  controller: _emailController,
                ),
                SizedBox(height: 20),
                ReusableTextField(
                  labelText: 'Mot de passe',
                  obscureText: true,
                  controller: _passwordController,
                ),
                SizedBox(height: 25),
                loading
                    ? Center(child: CircularProgressIndicator())
                    : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (keyForm.currentState!.validate()) {
                            loginF();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: EdgeInsets.symmetric(
                            horizontal: 100,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        child: Text(
                          'Se connecter',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
