import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  PageCompteur({super.key});

  //variable pour stocker la valeur du compteur
  int _compteur = 0;

  @override
  State<PageCompteur> createState() =>  PageCompteurState();
}

class PageCompteurState extends State <PageCompteur> {
  @override
  Widget build(BuildContext context) {
    debugPrint("Lancement de la méthode build: ${widget._compteur}");
    return Scaffold(
      appBar: AppBar(
        
        title: Text("Page compteur"),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text
              ("Compteur ", 
              style: TextStyle(fontSize: 30)
              ),
              SizedBox(height: 20),//Pour insérer un séparateur entre le texte et le compteur
              Text("${widget._compteur}",style: TextStyle(fontSize: 50),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton( //Pour ajouter un bouton flottant
        onPressed: () {
          debugPrint("Incrémentation du compteur !");
          widget._compteur++;//Pour incrémenter la valeur du compteur
          setState(() {}); //Pour mettre à jour l'affichage du compteur, relancer le bluid
          debugPrint("Valeur du compteur : ${widget._compteur}");
        },
        child: Icon(Icons.add, color: Colors.white,),// le + dans le bouton flottant
        backgroundColor: Colors.red.shade900,
      ),
    );
  }
}