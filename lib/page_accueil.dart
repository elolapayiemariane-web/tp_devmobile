import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const new({super.key});

  
  @override
  Widget build(BuildContext context) {
    return Scaffold( //widget qui représente une page avec une barre d'application et un corps
      appBar: AppBar(
        leading: Icon(Icons.search), //icône de la barre d'application
        actions: [
          IconButton( //couleur de l'icône
            onPressed: () {
              //Toutes les actions du bouton
              debugPrint("Navigation vers la page de profil !");
              Navigator.pushNamed(context, '/page-profil'); //navigation vers la page de profil
            },
            icon: Icon(Icons.person,  color: Colors.white), //icône de l'action
            tooltip: 'Voir la page de profil', //info-bulle de l'action
          ),
          IconButton(
            onPressed: () {
              //Toutes les actions du bouton
              debugPrint("Navigation vers la page de paramètre !");
              Navigator.pushNamed(context, '/page-parametre'); //navigation vers la page de paramètre
            }, 
            icon: Icon(Icons.settings,  color: Colors.white), //icône de l'action
            tooltip: 'Page paramètre', //info-bulle de l'action
          ),
          IconButton(
            tooltip: 'Accéder à la page de compteur', //info-bulle de l'action
            onPressed: () {
              //Toutes les actions du bouton
              debugPrint("Navigation vers la page de compteur !");
              Navigator.pushNamed(context, '/page-compteur'); //navigation vers la page de compteur
            }, 
            icon: Icon(Icons.countertops),
          ),
        ],
        backgroundColor: Colors.deepOrange, //couleur de fond de la barre d'application
        foregroundColor: Colors.white, //couleur du texte de la barre d'application
        title: const Text("Accueil"),
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical, //direction du scroll
          child: Container(
            width: double.infinity,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Bienvenue sur l'application !"),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(   
                    color: Colors.blue[300],
                    border: Border.all(color: Colors.grey),
                    ),
                  ),
                  Text(
                    "Cette application est fonctionnelle !",
                  textAlign: TextAlign.center,
                  ),
                  Container(
                    width: 200,
                    height: 800, 
                    margin: EdgeInsets.all(200),
                    decoration: BoxDecoration(   
                      border: Border.all(color: Colors.black),
                      color: Colors.green.shade900,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
            ]
            ),
        
          ),
        ),
      
      ),
    );

  }
}
