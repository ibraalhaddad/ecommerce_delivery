import 'package:deliveryapp/controller/favorite_controller.dart';
import 'package:deliveryapp/controller/home_controller.dart';
import 'package:deliveryapp/core/class/statusrequest.dart';
import 'package:deliveryapp/core/functions/handingdatacontroller.dart';
import 'package:deliveryapp/core/services/services.dart';
import 'package:deliveryapp/data/datasource/remote/offer_data.dart';
import 'package:deliveryapp/data/datasource/remote/test_data.dart';
import 'package:deliveryapp/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OffersController extends SearchMixController {
  OfferData offersData = OfferData(Get.find());
  FavoriteController controllerFav = Get.put(FavoriteController());

  List<ItemsModel> data = [];

  late StatusRequest statusRequest;
  MyServices myServices = Get.find();

  getData() async {
    statusRequest = StatusRequest.loading;

    var response = await offersData.getData();

    print("=============================== Controller $response ");

    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        List listdata2 = response['data'];
        data.addAll(listdata2.map((e) => ItemsModel.fromJson(e)));
        if (data.isEmpty) {
          statusRequest = StatusRequest.failure;
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  @override
  void onInit() {
    search = TextEditingController();
    getData();
    super.onInit();
  }
}
