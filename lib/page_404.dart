import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Page404 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 235, 23, 23),
        foregroundColor: Colors.white,
        title: const Text("Page 404"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 235, 23, 23),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 12,
            children: [
              Text( 
                "Erreur 404 : Page non trouvée",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
              TextButton(onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/mariane',
                  (predicate) => false); //supprimer toutes les pages de la pile de navigation et retourner à la page d'accueil, rootstate
              }, 
              child: Text("Retourner à l'accueil")),
            ],
          ),
        ),
      ),
    );
  }
}