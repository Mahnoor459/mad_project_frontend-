class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;

  FoodItem({
    required this.id, 
    required this.name, 
    required this.description, 
    required this.price, 
    required this.image, 
    required this.category
  });

  // This function converts the JSON from your Node.js API into a Flutter Object
  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'].toString(),
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      category: json['category'],
    );
  }
}