// import 'dart:async';
// import 'package:ecommercecourse/core/class/statusrequest.dart';
// import 'package:ecommercecourse/core/functions/handingdatacontroller.dart';
// import 'package:ecommercecourse/data/datasource/remote/orders/details_data.dart';
// import 'package:ecommercecourse/data/model/cartmodel.dart';
// import 'package:ecommercecourse/data/model/ordersmodel.dart';
import 'package:deliveryapp/core/class/statusrequest.dart';
import 'package:deliveryapp/core/functions/handingdatacontroller.dart';
import 'package:deliveryapp/data/datasource/remote/orders/details_data.dart';
import 'package:deliveryapp/data/model/cartmodel.dart';
import 'package:deliveryapp/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrdersDetailsController extends GetxController {
  OrdersDetailsData ordersDetailsData = OrdersDetailsData(Get.find());

  List<CartModel> data = [];

  late StatusRequest statusRequest;

  late OrdersModel ordersModel;

  // Completer<GoogleMapController>? completercontroller;
  MapController? mapController;

  List<Marker> markers = [];

  double? lat;
  double? long;

  // CameraPosition? cameraPosition;
  MapOptions? cameraPosition;

  intialData() {
    if (ordersModel.ordersType == 0) {
      cameraPosition = MapOptions(
        initialCenter: LatLng(double.parse(ordersModel.addressLat! .toString()),
            double.parse(ordersModel.addressLong! .toString())),
        initialZoom: 12.4746,
      );
      markers.add(
      Marker(
        point: LatLng(double.parse(ordersModel.addressLat!.toString()),
            double.parse(ordersModel.addressLong! .toString())),
        child: const Icon(
          Icons.location_pin,
          color: Colors.red,
          size: 40.0,
        ),
      ),
    );
    }
  }

 
  @override
  void onInit() {
    ordersModel = Get.arguments['ordersmodel'];
    mapController =MapController();
    intialData();
    getData();
    super.onInit();
  }

  getData() async {
    statusRequest = StatusRequest.loading;

    var response = await ordersDetailsData.getData(ordersModel.ordersId! .toString());

    print("=============================== Controller $response ");

    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success"){
        List listdata = response['data'];
        data.addAll(listdata.map((e) => CartModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }
}
