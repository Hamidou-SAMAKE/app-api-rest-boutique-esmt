import 'package:app_api_rest_boutique/pages/page_acceuil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/page-compteur";
  static final Map<String, WidgetBuilder> route = {
    "/page-compteur": (context) => const PageCompteur(),
    "/page-acceuil": (context) => const PageAcceuil(),
  }; // parce qu'on connait la valeur en avance
}
