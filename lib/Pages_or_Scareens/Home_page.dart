import 'package:creating_first_project_alhamdulillah/models/catlog.dart';
import 'package:creating_first_project_alhamdulillah/widgets/drawer.dart';
import 'package:creating_first_project_alhamdulillah/widgets/item_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final int num1 = 30;
  final String name = "Yaseen";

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
