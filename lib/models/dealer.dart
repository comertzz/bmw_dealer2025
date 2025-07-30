import 'package:google_maps_flutter/google_maps_flutter.dart';

class Dealer {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String email;
  final String website;
  final double latitude;
  final double longitude;
  final String type;
  final List<String> services;
  final String workingHours;

  Dealer({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.email,
    required this.website,
    required this.latitude,
    required this.longitude,
    required this.type,
    required this.services,
    required this.workingHours,
  });

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      phone: json['phone'],
      email: json['email'],
      website: json['website'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      type: json['type'],
      services: List<String>.from(json['services']),
      workingHours: json['workingHours'],
    );
  }

  LatLng get position => LatLng(latitude, longitude);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'phone': phone,
      'email': email,
      'website': website,
      'latitude': latitude,
      'longitude': longitude,
      'type': type,
      'services': services,
      'workingHours': workingHours,
    };
  }

  // Copy with method for immutability
  Dealer copyWith({
    String? id,
    String? name,
    String? address,
    String? phone,
    String? email,
    String? website,
    double? latitude,
    double? longitude,
    String? type,
    List<String>? services,
    String? workingHours,
  }) {
    return Dealer(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      type: type ?? this.type,
      services: services ?? this.services,
      workingHours: workingHours ?? this.workingHours,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Dealer && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Dealer(id: $id, name: $name, address: $address)';
  }
} 