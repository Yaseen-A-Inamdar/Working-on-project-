class CatalogModel {
  static final items = [
    Item(
      id: "mobile001",
      name: "OnePlus 11R",
      desc: "Samsung flagship phone with powerful camera and performance",
      price: 1199,
      color: "#1E1E1E",
      image: "https://m.media-amazon.com/images/I/71lD7eGdW-L._SX679_.jpg",
    ),
  ];
}

class Item {
  final String id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String image;
  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
  });
}
