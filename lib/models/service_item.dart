class ServiceItem {
  final String id, name, category, description, imageUrl, duration;
  final int price;

  const ServiceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.duration,
    required this.price,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> j) => ServiceItem(
        id: j['id'].toString(),
        name: j['name'] ?? '',
        category: j['category'] ?? '',
        description: j['description'] ?? '',
        imageUrl: j['imageUrl'] ?? '',
        duration: j['duration'] ?? '',
        price: (j['price'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'description': description,
        'imageUrl': imageUrl,
        'duration': duration,
        'price': price,
      };
}
