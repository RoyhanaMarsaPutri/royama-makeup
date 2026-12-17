class ServiceItem {
  final String id, name, category, description, imageUrl, duration;
  final String detail, suitableFor;
  final List<String> includes, preparation;
  final int price;

  const ServiceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.duration,
    required this.price,
    this.detail = '',
    this.suitableFor = '',
    this.includes = const [],
    this.preparation = const [],
  });

  static List<String> _strings(dynamic v) =>
      v is List ? v.map((e) => e.toString()).toList() : <String>[];

  factory ServiceItem.fromJson(Map<String, dynamic> j) => ServiceItem(
        id: j['id'].toString(),
        name: j['name'] ?? '',
        category: j['category'] ?? '',
        description: j['description'] ?? '',
        imageUrl: j['imageUrl'] ?? '',
        duration: j['duration'] ?? '',
        price: (j['price'] as num?)?.toInt() ?? 0,
        detail: j['detail'] ?? '',
        suitableFor: j['suitableFor'] ?? '',
        includes: _strings(j['includes']),
        preparation: _strings(j['preparation']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'description': description,
        'imageUrl': imageUrl,
        'duration': duration,
        'price': price,
        'detail': detail,
        'suitableFor': suitableFor,
        'includes': includes,
        'preparation': preparation,
      };
}
