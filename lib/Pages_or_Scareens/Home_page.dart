import 'package:creating_first_project_alhamdulillah/models/catlog.dart';
import 'package:creating_first_project_alhamdulillah/widgets/drawer.dart';
import 'package:creating_first_project_alhamdulillah/widgets/item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int num1 = 30;

  final String name = "Gous";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final catlogJson = await rootBundle.loadString("assets/files/catalog.json");
    final decodedData = jsonDecode(catlogJson);
    var productsData = decodedData["proudcts"];
    print(productsData);
  }

  @override
  Widget build(BuildContext context) {
    final dumyList = List.generate(20, (index) => CatalogModel.items[0]);
    return Scaffold(
      appBar: AppBar(title: Text("Catalog App")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: dumyList.length,
          itemBuilder: (context, index) {
            return ItemWidget(item: dumyList[index]);
          },
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
