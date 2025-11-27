import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:latihan_responsi/models/amibo.dart';
//import '../models/amiibo.dart';

class ApiService extends ChangeNotifier {
  static const String _base = 'https://www.amiiboapi.com/api/amiibo';

  bool loading = false;
  List<Amiibo> items = [];

  Future<void> fetchAll() async {
    loading = true;
    notifyListeners();
    try {
      final res = await http.get(Uri.parse(_base));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body)['amiibo'] as List;
        items = data.map((e) => Amiibo.fromJson(e)).toList();
      }
    } catch (e) {
      // ignore
    }
    loading = false;
    notifyListeners();
  }

  Future<List<Amiibo>> search(String q) async {
    if (q.trim().isEmpty) return items;
    return items.where((a) => a.name.toLowerCase().contains(q.toLowerCase())).toList();
  }
}