class Items {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;

  Items({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

// special type of constructor to create Items object from json data
  factory Items.fromJson(Map<String, dynamic> json) { 
    return Items(
      id: json['id'],
      name: json['name'],
      price: double.parse(json['price'].toString()),
      imageUrl: json['imageUrl'],
      description: json['description'],
    );
  }
}
