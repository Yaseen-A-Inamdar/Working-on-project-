import 'package:flutter/material.dart';
import 'package:creating_first_project_alhamdulillah/models/catlog.dart';

class ItemWidget extends StatelessWidget {
  final Item item;

  const ItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      // color: Colors.amberAccent,
      child: ListTile(
        onTap: () {
          print("${item.name} presed");
        },
        leading: Image.network(item.image),
        title: Text(item.name),
        subtitle: Text(
          item.desc,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 10),
        ),
        trailing: Text(
          "\$${item.price}",
          textScaleFactor: 1.5,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
