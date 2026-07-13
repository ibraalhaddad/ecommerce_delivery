import 'dart:io';

import 'package:deliveryapp/controller/homescreen_controller.dart';
import 'package:deliveryapp/core/constant/color.dart';
import 'package:deliveryapp/core/constant/routes.dart';
import 'package:deliveryapp/core/functions/alertexitapp.dart';
import 'package:deliveryapp/view/widget/home/custombottomappbarhome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeScreenControllerImp());
    return GetBuilder<HomeScreenControllerImp>(
        builder: (controller) => Scaffold(
            appBar: AppBar(title: Text("Orders")),
            // floatingActionButton: FloatingActionButton(
            //     backgroundColor: AppColor.primaryColor,
            //     onPressed: () {
            //       Get.toNamed(AppRoute.cart);
            //     },
            //     child: const Icon(Icons.shopping_basket_outlined)),
            // floatingActionButtonLocation:
            //     FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: const CustomBottomAppBarHome(),
            body: WillPopScope(
                child: controller.listPage.elementAt(controller.currentpage),
                onWillPop: (() => alertExitApp()))));
  }
}
