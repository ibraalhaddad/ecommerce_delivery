import 'package:deliveryapp/controller/homescreen_controller.dart';
import 'package:deliveryapp/view/widget/home/custombuttonappbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomAppBarHome extends StatelessWidget {
  const CustomBottomAppBarHome({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenControllerImp>(
        builder: (controller) => BottomAppBar(
            shape: const CircularNotchedRectangle(),
            notchMargin: 10,
            child: Row(
              children: [
                ...List.generate(controller.listPage.length, ((index) {
                  return Expanded(
                    child: CustomButtonAppBar(
                        textbutton: controller.bottomappbar[index]['title'],
                        icondata: controller.bottomappbar[index]['icon'],
                        onPressed: () {
                          controller.changePage(index);
                        },
                        active: controller.currentpage == index ? true : false),
                  );
                }))
              ],
            )));
  }
}
