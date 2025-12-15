import 'dart:convert';

import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:app_api_rest_boutique/services/api_services.dart';
import 'package:flutter/material.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  List<Map<String, dynamic>> data = [];
  bool _isloading = false;
  @override
  void initState() {
    // elle s'execute une seule fois
    // TODO: implement initState
    super.initState();
    ApiServices apiServices = ApiServices();
    _isloading = true; // avant de lancer l'appelle
    //final result = await apiServices.getData("https://jsonplaceholder.typicode.com/users");
    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((
      result,
    ) {
      print(jsonEncode(result)); // debugage pour voir ce qui est affiché
      setState(() {
        _isloading = false;
        data = List<Map<String, dynamic>>.from(result);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: EndDrawerPerso(),
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("Page Acceuil"),
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3,
            ),

            borderRadius: BorderRadius.circular(10),
          ),
          child: _isloading
              ? CircularProgressIndicator()
              : ((data.length > 0 /*si données non vide*/ )
                    ? ListView.separated(
                        itemCount: data.length,
                        separatorBuilder: (context, index) {
                          return Divider(
                            color: Theme.of(context).colorScheme.tertiary,
                            thickness: 4,
                          );
                        },
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?img=${data[index]["id"]}",
                              ),
                              radius: 60,
                            ),
                            title: Text(data[index]["name"]),
                            subtitle: Text(data[index]["email"]),
                          );
                        },
                      )
                    : Text(
                        "Liste vide ! ",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium /*affiche texte aucune donnée*/,
                      )),
        ),
      ),
    );
  }
}
