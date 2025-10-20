import 'package:flutter/material.dart';
import 'package:livraison_mht/auth/components/reusable_textfield.dart';
import 'package:livraison_mht/commandes/detail.dart';
import 'package:livraison_mht/commandes/index.dart';
import 'package:livraison_mht/services/auth_service.dart';
import 'package:livraison_mht/services/constant_function.dart';
import 'package:livraison_mht/services/store_session.dart';
import 'package:livraison_mht/style.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Map<String, dynamic> enCours = {}, livree = {}, annulees = {};
  String username="";
  List<Map<String, dynamic>> commandes = [];
  void loadData() async {
    var apiResponse = await dashboardDatas();
    var datas = apiResponse.data! as Map<String, dynamic>;
    enCours = datas['commande_infos']["en_cours"];
    livree = datas['commande_infos']["livrée"];
    annulees = datas['commande_infos']["échouée"];
    commandes = List<Map<String, dynamic>>.from(datas['commandes']);
    username= await livreurName();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgp,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Column(children: [
        Text(username)],),
        backgroundColor: Colors.red,
        actions: [
          IconButton(onPressed: (){
            setState(() {
              enCours={};
            });
            loadData();
          }, icon: Icon(Icons.refresh)),
          IconButton(onPressed: (){
            confirmeLogout(context);
          }, icon: Icon(Icons.logout)),
        ],
      ),
      body:
          enCours.isEmpty
              ? Center(child: CircularProgressIndicator())
              : Padding(
                padding: const EdgeInsets.all(10),
                child: SingleChildScrollView(
                  // ✅ Ajout d’un scroll global
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ✅ GridView contenu dans une hauteur fixe
                      SizedBox(
                        height:
                            200, // ou MediaQuery.of(context).size.height * 0.3
                        child: GridView.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 7,
                          crossAxisSpacing: 7,
                          childAspectRatio: 2,
                          physics:
                              const NeverScrollableScrollPhysics(), // empêche le scroll interne
                          children: [
                            _buildDashboardCard(
                              "Nb Commandes",
                              formatCurrency(enCours['nb_commande']),
                              dangerC,
                              warningC,
                            ),
                            _buildDashboardCard(
                              "Total commandes",
                              "${formatCurrency(enCours['v_commande'])}F",
                              warningC,
                              darkT,
                            ),
                            _buildDashboardCard(
                              "Commandes livrées",
                              "${formatCurrency(livree['v_commande'])}F",
                              greenC,
                              greenC,
                            ),
                            _buildDashboardCard(
                              "Nb commandes annulées",
                              formatCurrency(annulees['nb_commande']),
                              dangerC,
                              orangeC,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ✅ Liste des commandes
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Dernières commandes",
                            style: TextStyle(
                              fontSize: 18,
                              color: darkT,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (builder) => CommandeIndex(),
                                ),
                              );
                            },
                            label: title("Voir tous", color: warningC),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: commandes.length,
                        itemBuilder: (context, index) {
                          final commande = commandes[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 6),
                            child: ListTile(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder:
                                        (builder) => CommandeDetailPage(
                                          commandeId: commande['id'],
                                        ),
                                  ),
                                );
                              },
                              leading: const Icon(
                                Icons.shopping_cart,
                                color: Colors.red,
                              ),
                              title: Text("N°C #${commande['document_num']}"),
                              subtitle: Text("Client : ${commande['phone']} "),
                              trailing: Text("${commande['statut']}"),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
    );
  }

  Widget _buildDashboardCard(
    String titleText,
    String value,
    Color valueColor,
    Color borderColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: whiteC,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [title(titleText), valueTitle(value, valueColor)],
      ),
    );
  }
}
