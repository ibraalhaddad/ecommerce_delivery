import 'package:deliveryapp/controller/orders/accepted_controller.dart';
import 'package:deliveryapp/controller/orders/pending_controller.dart';
import 'package:deliveryapp/core/class/handlingdataview.dart';
import 'package:deliveryapp/view/widget/orders/orderslistcard.dart';
import 'package:deliveryapp/view/widget/orders/orderslistcardaccepted.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrdersAccepted extends StatelessWidget {
  const OrdersAccepted({super.key});
  @override
  Widget build(BuildContext context) {
    OrdersAcceptedController controller = Get.put(OrdersAcceptedController());
    return Container(
      padding: const EdgeInsets.all(10),
      child: GetBuilder<OrdersAcceptedController>(
          builder: ((controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: ListView.builder(
                itemCount: controller.data.length,
                itemBuilder: ((context, index) =>
                    CardOrdersListAccepted(listdata: controller.data[index])),
              )))),
    );
  }
}
