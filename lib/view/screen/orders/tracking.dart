// // // ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors
// //
// // import 'package:ecommercecourse/controller/orders/details_controller.dart';
// // import 'package:ecommercecourse/core/class/handlingdataview.dart';
// // import 'package:ecommercecourse/core/constant/color.dart';
import 'package:deliveryapp/controller/orders/details_controller.dart';
import 'package:deliveryapp/controller/orders/tracking_controller.dart';
import 'package:deliveryapp/core/class/handlingdataview.dart';
import 'package:deliveryapp/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrdersTracking extends StatelessWidget {
  const OrdersTracking({super.key});

  @override
  Widget build(BuildContext context) {
    TrackingController controller = Get.put(TrackingController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders Tracking'),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: GetBuilder<TrackingController>(
            builder: ((controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: Column(children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      width: double.infinity,
                      child:
                          // GoogleMap(
                          //   mapType: MapType.normal,
                          //   markers: controller.markers.toSet(),
                          //   initialCameraPosition: controller.cameraPosition!,
                          //   onMapCreated: (GoogleMapController controllermap) {
                          //     controller.completercontroller!
                          //         .complete(controllermap);
                          //   },
                          // ),
                          FlutterMap(
                        mapController: controller.mapController!,
                        options: controller.cameraPosition!,
                      //  controller.mapController = contr
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            subdomains: const ['a', 'b', 'c'],
                          ),
                          MarkerLayer(
                            markers: controller.markers,
                            rotate: true,

                          ),
                        ],
                      ),
                    ),
                  ),
                ])))),
      ),
    );
  }
}
