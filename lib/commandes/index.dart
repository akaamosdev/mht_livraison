import 'package:flutter/material.dart';
import 'package:livraison_mht/commandes/detail.dart';
import 'package:livraison_mht/services/auth_service.dart';
import 'package:livraison_mht/style.dart';

class CommandeIndex extends StatefulWidget {
  const CommandeIndex({super.key});

  @override
  State<CommandeIndex> createState() => _CommandeIndexState();
}

class _CommandeIndexState extends State<CommandeIndex> {
  List<Map<String, dynamic>> commandes = [];
  String statut="",search="";
  bool loading=false;
  void loadData() async {
    setState(() {
      loading=true;
    });
    var data = await commandeIndex(statut,search);
    setState(() {
      commandes = List<Map<String, dynamic>>.from(data.data! as List);
    });
    setState(() {
      loading=false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: title("Mes commandes", color: whiteC),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                onChanged: (value) {
                  setState(() {
                    search=value;
                  });
                  loadData();
                },
                decoration: InputDecoration(
                  hintText: "N° commande...",
                  filled: true,
                  //  border:OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            statut="en_cours";
                          });
                          loadData();
                        },
                        
                        child: title("En cours"),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                           setState(() {
                            statut="livrée";
                          });
                          loadData();
                        },
                        child: title("Livrées"),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                           setState(() {
                            statut="échouée";
                          });
                          loadData();
                        },
                        child: title("Annulées"),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
             loading?Center(child: CircularProgressIndicator(),) :ListView.builder(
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
                                (builder) => CommandeDetailPage(commandeId: commande['id']),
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
}
