import 'package:flutter/material.dart';//les paramètres globaux de l'application
import 'package:tp_devmobile/page_accueil.dart';//importation de la page d'accueil
import 'package:tp_devmobile/page_404.dart';//importation de la page 404
import 'package:tp_devmobile/page_profil.dart';//importation de la page de profil
import 'package:tp_devmobile/page_parametre.dart';//importation de la page de paramètres
import 'package:tp_devmobile/page_compteur.dart';//importation de la page du compteur

void main (){
  runApp(const MonApplicationDeTest()); //Pour lancer l'application
}

class MonApplicationDeTest extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //bannière de débogage désactivée
      title: "INGC2 - TP Devmobile",
      home: PageAccueil(),
      onUnknownRoute: (settings){
      return MaterialPageRoute(builder: (context) => Page404());
      },
      routes: {
        '/mariane': (context) => PageAccueil(),
        '/page-profil': (context) => PageProfil(),
        '/page-parametre': (context) => PageParametre(),
        '/page-compteur': (context) => PageCompteur(),
      },
      );  
  }
}