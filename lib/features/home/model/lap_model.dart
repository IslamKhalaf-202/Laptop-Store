class LapModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final List<String> images;


  LapModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.images,

  });

  factory LapModel.fromJson(Map<String, dynamic> json) {
    return LapModel(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      images: List<String>.from(json['images']),
    );
  }
}