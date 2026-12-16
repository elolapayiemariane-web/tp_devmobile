import 'package:flutter/material.dart';

class PageParametre extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Paramètres"),
      ),
    );
  }
}