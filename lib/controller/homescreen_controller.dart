import 'package:deliveryapp/view/screen/orders/accepted.dart';
import 'package:deliveryapp/view/screen/orders/pending.dart';
import 'package:deliveryapp/view/screen/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController {
  changePage(int currentpage);
}

class HomeScreenControllerImp extends HomeScreenController {
  int currentpage = 0;

  List<Widget> listPage = [
    const OrdersPending(),
    // const MyFavorite(),
    // OffersView(),
    // NotificationView() ,
    // Column(
    //   mainAxisAlignment: MainAxisAlignment.center,
    //   children: [Center(child: Text("Profile"))],
    // ),

    const OrdersAccepted(),
    const Settings(),
  ];

  List bottomappbar = [
    {"title": "pending", "icon": Icons.home},
    // {"title": "notification", "icon": Icons.notifications_active_outlined},
    // {"title": "offers", "icon": Icons.offline_bolt_outlined},
    {"title": "accepted", "icon": Icons.add_shopping_cart_outlined},
    {"title": "settings", "icon": Icons.settings}
  ];

  @override
  changePage(int i) {
    currentpage = i;
    update();
  }
}
