class Restaurant {
  final int id;
  final String name;
  final String image;
  final String description;

  Restaurant({required this.id, required this.name, required this.image, required this.description});

  factory Restaurant.fromJson(Map<String,dynamic> json){
    return Restaurant(id: int.tryParse(json['id'].toString()) ?? 0, name: json['name']?? '', image: json['image']?? '', description: json['description']?? '');

  }
}