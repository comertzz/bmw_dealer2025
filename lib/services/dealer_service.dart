import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/dealer.dart';

class DealerService {
  static Future<List<Dealer>> loadDealers() async {
    try {
      // JSON dosyasını oku
      final String response = await rootBundle.loadString('assets/data/bmw_dealers.json');
      
      // JSON'u parse et
      final Map<String, dynamic> data = json.decode(response);
      
      // Dealers listesini al
      final List<dynamic> dealersJson = data['dealers'];
      
      // Her dealer'ı Dealer objesine çevir
      final List<Dealer> dealers = dealersJson
          .map((json) => Dealer.fromJson(json))
          .toList();
      
      return dealers;
    } catch (e) {
      print('Dealer verileri yüklenirken hata: $e');
      return [];
    }
  }

  static Future<Dealer?> getDealerById(String id) async {
    final dealers = await loadDealers();
    try {
      return dealers.firstWhere((dealer) => dealer.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<List<Dealer>> searchDealers(String query) async {
    final dealers = await loadDealers();
    return dealers.where((dealer) =>
        dealer.name.toLowerCase().contains(query.toLowerCase()) ||
        dealer.address.toLowerCase().contains(query.toLowerCase()) ||
        dealer.type.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
} 