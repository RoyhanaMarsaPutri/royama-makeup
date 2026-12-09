import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service_item.dart';

class ApiService {
  // GANTI USERNAME dengan username GitHub kamu (file: api/services.json di repo).
  static const String url =
      'https://raw.githubusercontent.com/RoyhanaMarsaPutri/royama-makeup/main/data/services.json';

  Future<List<ServiceItem>> fetchServices() async {
    final res = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) {
      throw Exception('Server error ${res.statusCode}');
    }
    final data = jsonDecode(utf8.decode(res.bodyBytes)) as List;
    return data.map((e) => ServiceItem.fromJson(e as Map<String, dynamic>)).toList();
  }
}
