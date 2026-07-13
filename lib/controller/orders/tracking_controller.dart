import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:deliveryapp/core/class/statusrequest.dart';
import 'package:deliveryapp/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:latlong2/latlong.dart';

class TrackingController extends GetxController {
  StreamSubscription<Position>? positionStream;

  MapController? mapController;

  late StatusRequest statusRequest = StatusRequest.success;

  late OrdersModel ordersModel;

  List<Marker> markers = [];

  // double? lat;
  // double? long;

  // CameraPosition? cameraPosition;
  MapOptions? cameraPosition;

  double? destlat;
  double? destlong;

  double? currentlat;
  double? currentlong;

  getCurrentLocation() {
    cameraPosition = MapOptions(
      initialCenter: LatLng(double.parse(ordersModel.addressLat!.toString()),
          double.parse(ordersModel.addressLong!.toString())),
      initialZoom: 12.4746,
    );

    //destenation
    markers.add(
      Marker(
        point: LatLng(double.parse(ordersModel.addressLat!.toString()),
            double.parse(ordersModel.addressLong!.toString())),
        child: const Icon(
          Icons.location_pin,
          color: Colors.red,
          size: 40.0,
        ),
      ),
    );
    positionStream =
        Geolocator.getPositionStream().listen((Position? position) {
      print("=============================Current postion");
      print(position!.latitude);
      print(position.longitude);

      //current
      // markers.removeLast();
      markers.add(
        Marker(
          point: LatLng(position.latitude, position.longitude),
          child: const Icon(
            Icons.location_pin,
            color: Colors.red,
            size: 40.0,
          ),
        ),
      );
      update();
    });
  }

  @override
  void onInit() {
    // TODO: implement onInit
    mapController = MapController();
    ordersModel = Get.arguments['ordersmodel'];
    getCurrentLocation();
    super.onInit();
  }
}
