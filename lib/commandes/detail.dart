import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:livraison_mht/dashboard/dashboard_page.dart';
import 'package:livraison_mht/services/auth_service.dart';
import 'package:livraison_mht/services/constant_function.dart';
import 'package:livraison_mht/services/store_session.dart';
import 'package:livraison_mht/style.dart';

class CommandeDetailPage extends StatefulWidget {
  final int commandeId;

  const CommandeDetailPage({Key? key, required this.commandeId})
    : super(key: key);

  @override
  State<CommandeDetailPage> createState() => _CommandeDetailPageState();
}

class _CommandeDetailPageState extends State<CommandeDetailPage> {
  bool loading = false;
  Map<String, dynamic> documents = {};
  List<Map<String, dynamic>> lignes = [];

  void changeStatut(String statut) async {
    setState(() {
      loading = true;
    });
    var chs = await changeStatutLivraison(documents['livraison_id'], statut);
    if (chs.error == null) {
      msgScalfold("Livraison mise à jour avec succès", context);
    } else {
      msgScalfold(chs.error.toString(), context);
    }
    setState(() {
      loading = false;
    });
    loadData();
  }

  void loadData() async {
    var apiResponse = await detailCommande(widget.commandeId);
    var datas = apiResponse.data! as Map<String, dynamic>;
    lignes = List<Map<String, dynamic>>.from(datas['lignes']);
    documents = datas['documents'];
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
        leading: IconButton(
          onPressed: () {
            navigation(context, DashboardPage());
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: const Text("Détails de la commande"),
        backgroundColor: Colors.red,
        actions: [
          IconButton(onPressed: ()async{
            await launchPhoneDialer(documents['phone'].toString());
          }, icon: Icon(Icons.phone,color: Colors.black,))
        ],
      ),
      body:
          documents.isEmpty
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: const EdgeInsets.all(7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🧾 Informations principales
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Commande #${documents['document_num']}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.parse(documents['document_date']))}",
                                ),
                                Chip(
                                  label: Text(
                                    documents['statut'],
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  backgroundColor: _getStatutColor(
                                    documents['statut'],
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 20, thickness: 1),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Total à payer :",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "${formatCurrency(documents['montant_net'])} FCFA",
                                  style: TextStyle(
                                    color: warningC,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 👤 Informations client
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.map)),
                        title: Text("Information de livraison"),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Téléphone : ${documents['phone']}"),
                            Text(
                              "Commune : ${documents['commune'].toString().toUpperCase()}",
                            ),
                            Text("Adresse : ${documents['address']}"),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Articles commandés",
                      style: TextStyle(
                        fontSize: 16,
                        color: darkT,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    ListView.builder(
                      itemCount: lignes.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final article = lignes[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: const Icon(
                              Icons.inventory_2,
                              color: Colors.red,
                            ),
                            title: Text(article['name']),
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Quantité : ${article['qte']} X ${formatCurrency(article['prix_vente_ttc'])}",
                                ),
                                title(
                                  "${formatCurrency(article['montant_net'])} FCFA",
                                  color: Colors.deepOrange,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 5),

                    documents['statut'] == "en_cours"
                        ? loading
                            ? Center(child: CircularProgressIndicator())
                            : Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: greenC,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 40,
                                        vertical: 13,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      changeStatut("livrée");
                                    },
                                    icon: const Icon(Icons.check_circle),
                                    label: const Text("Marquer comme livrée"),
                                  ),
                                ),
                                SizedBox(height: 15),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: warningC,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 13,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      changeStatut("livrée_partielle");
                                    },
                                    icon: const Icon(Icons.refresh),
                                    label: const Text("Livraison partielle"),
                                  ),
                                ),
                                SizedBox(height: 15),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 13,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      // action ici : marquer comme livrée, annuler, etc.
                                      changeStatut("échouée");
                                    },
                                    icon: const Icon(Icons.close),
                                    label: const Text("Annuler la commande"),
                                  ),
                                ),
                                SizedBox(height: 15),
                              ],
                            )
                        : SizedBox(),
                  ],
                ),
              ),
    );
  }

  Color _getStatutColor(String statut) {
    switch (statut.toLowerCase()) {
      case 'livrée':
        return Colors.green;
      case 'en_cours':
        return Colors.orange;
      case 'annulée':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
