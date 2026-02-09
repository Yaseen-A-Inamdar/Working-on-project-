import 'package:creating_first_project_alhamdulillah/widgets/drawer.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final int num1 = 30;
  final String name = "Yaseen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catalog App")),
      body: Center(
        child: Container(
          child: Text("Wellcome to $num1 days  flutter by $name, brokey 62 "),
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
