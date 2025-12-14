import "package:app_api_rest_boutique/pages/page_compteur.dart";
import "package:app_api_rest_boutique/utils/app_constantes.dart";
import "package:app_api_rest_boutique/utils/routeur.dart";
import "package:app_api_rest_boutique/utils/theme_perso.dart";
import "package:flutter/material.dart";
//import 'package:app_api_rest_boutique/main.dart';

void main() {
  runApp(MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstantes.nomDeApplication,
      debugShowCheckedModeBanner: false,
      themeMode:
          ThemeMode.system, //en fonction du mode du systeme d'exploitataion
      // definir les couleurs
      theme: ThemePerso.modeclair, // l'attribut "theme" pour mode claire
      darkTheme:
          ThemePerso.modesombre, // l'attribut "darkTheme" pour mode sombre
      initialRoute: Routeur.routeInitiale,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => const PageCompteur()),
      routes: Routeur.route,
    );
  }
}
