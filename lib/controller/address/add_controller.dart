// import 'dart:async';
// import 'package:ecommercecourse/core/class/statusrequest.dart';
// import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:deliveryapp/core/class/statusrequest.dart';
import 'package:deliveryapp/core/constant/routes.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddAddressController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;

  List<Marker> markers = [];

// Marker(
  //     point: currentLocation!,
  //     child: const Icon(
  //       Icons.location_pin,
  //       color: Colors.red,
  //       size: 40.0,
  //     ),
  //   ),

  LatLng? currentLocation;
  MapController? mapController;

  double? lat;
  double? long;

  onMapTap(tapPosition, LatLng latLng) {
    markers.clear();
    markers.add(
      Marker(
        point: latLng,
        child: const Icon(
          Icons.location_pin,
          color: Colors.red,
          size: 40.0,
        ),
      ),
    );
    lat = latLng.latitude;
    long = latLng.longitude;

    print(lat);
    print(long);
    update();
  }

  goToPageAddDetailsAddress() {
    Get.toNamed(AppRoute.addressadddetails,
        arguments: {"lat": lat.toString(), "long": long.toString()});
  }

  Position? postion;

  getCurrentLocation() async {
    postion = await Geolocator.getCurrentPosition();
    update();
    currentLocation = LatLng(postion!.latitude, postion!.longitude);
    // mapController!.move(currentLocation!, 15.0);
    update();
    lat = postion!.latitude;
    long = postion!.longitude;
    statusRequest = StatusRequest.none;
    update();
  }

  @override
  void onInit() {
    getCurrentLocation();
    mapController = MapController();
    print(lat);
    print(long);
    super.onInit();
  }
}
