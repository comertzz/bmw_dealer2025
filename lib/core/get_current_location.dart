import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

Future<LatLng> _getCurrentLocation() async {
  Location location = Location();

  // Check if location services are enabled
  bool serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) {
      throw Exception('Konum servisleri açık değil.');
    }
  }

  // Check location permission
  PermissionStatus permissionGranted = await location.hasPermission();
  if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await location.requestPermission();
    if (permissionGranted != PermissionStatus.granted) {
      throw Exception('Konum izni reddedildi.');
    }
  }

  if (permissionGranted == PermissionStatus.deniedForever) {
    throw Exception('Konum izni kalıcı olarak reddedildi.');
  }

  final position = await location.getLocation();
  return LatLng(position.latitude!, position.longitude!);
}
