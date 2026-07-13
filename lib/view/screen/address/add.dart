// import 'package:ecommercecourse/controller/address/add_controller.dart';
// import 'package:ecommercecourse/core/class/handlingdataview.dart';
// import 'package:ecommercecourse/core/constant/color.dart';
import 'package:deliveryapp/controller/address/add_controller.dart';
import 'package:deliveryapp/core/class/handlingdataview.dart';
import 'package:deliveryapp/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressAdd extends StatelessWidget {
  const AddressAdd({super.key});

  @override
  Widget build(BuildContext context) {
    AddAddressController controllerpage = Get.put(AddAddressController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('add new address'),
      ),
      body: Container(
        child: GetBuilder<AddAddressController>(
            builder: ((controllerpage) => HandlingDataView(
                statusRequest: controllerpage.statusRequest,
                widget: Column(children: [
                  Expanded(
                      child: Stack(
                    alignment: Alignment.center,
                    children: [
                      controllerpage.currentLocation == null
                          ? Center(child: CircularProgressIndicator())
                          : FlutterMap(
                              mapController: controllerpage.mapController!,
                              options: MapOptions(
                                initialCenter: controllerpage
                                    .currentLocation!, // Start position
                                initialZoom: 13.0,
                                minZoom: 3,
                                onTap:
                                    controllerpage.onMapTap, // Handle map tap
                              ),
                              children: [
                                TileLayer(
                                  urlTemplate:
                                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                  subdomains: const ['a', 'b', 'c'],
                                ),
                                MarkerLayer(
                                  markers: controllerpage.markers.isNotEmpty
                                      ? controllerpage.markers
                                      : [
                                          Marker(
                                            point:
                                                controllerpage.currentLocation!,
                                            child: const Icon(
                                              Icons.location_pin,
                                              color: Colors.red,
                                              size: 40.0,
                                            ),
                                          ),
                                        ],
                                  rotate: true,
                                ),
                              ],
                            ),
                      Positioned(
                        bottom: 10,
                        child: Container(
                          child: MaterialButton(
                            minWidth: 200,
                            onPressed: () {
                              controllerpage.goToPageAddDetailsAddress();
                            },
                            color: AppColor.primaryColor,
                            textColor: Colors.white,
                            child:
                                const Text("اكمال", style: TextStyle(fontSize: 18)),
                          ),
                        ),
                      )
                    ],
                  ))
                ])))),
      ),
    );
  }
}
