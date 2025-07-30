import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/dealer.dart';

abstract class DealerRepository {
  Future<List<Dealer>> getAllDealers();
  Future<Dealer?> getDealerById(String id);
  Future<List<Dealer>> searchDealers(String query);
}

class DealerRepositoryImpl implements DealerRepository {
  @override
  Future<List<Dealer>> getAllDealers() async {
    try {
      final String response = await rootBundle.loadString('assets/data/bmw_dealers.json');
      final Map<String, dynamic> data = json.decode(response);
      final List<dynamic> dealersJson = data['dealers'];
      final List<Dealer> dealers = dealersJson
          .map((json) => Dealer.fromJson(json))
          .toList();
      return dealers;
    } catch (e) {
      print('Dealer verileri yüklenirken hata: $e');
      return [];
    }
  }

  @override
  Future<Dealer?> getDealerById(String id) async {
    final dealers = await getAllDealers();
    try {
      return dealers.firstWhere((dealer) => dealer.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Dealer>> searchDealers(String query) async {
    final dealers = await getAllDealers();
    return dealers.where((dealer) =>
        dealer.name.toLowerCase().contains(query.toLowerCase()) ||
        dealer.address.toLowerCase().contains(query.toLowerCase()) ||
        dealer.type.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
} 