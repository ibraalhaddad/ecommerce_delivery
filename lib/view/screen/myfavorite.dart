// import 'package:deliveryapp/controller/myfavoritecontroller.dart';
// import 'package:deliveryapp/core/class/handlingdataview.dart';
// import 'package:deliveryapp/core/constant/routes.dart';
// import 'package:deliveryapp/view/widget/customappbar.dart';
// import 'package:deliveryapp/view/widget/myfavorite/customlistfavoriteitems.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class MyFavorite extends StatelessWidget {
//   const MyFavorite({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Get.put(MyFavoriteController());

//     return Scaffold(
//       body: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 10),
//         child: GetBuilder<MyFavoriteController>(
//             builder: ((controller) => ListView(children: [
//                   CustomAppBar(
//                     mycontroller: controller.search!,
//                     titleappbar: "Find Product",
//                     iconData: Icons.arrow_forward,
//                     // onPressedIcon: () {},
//                     onPressedSearch: () {
//                       controller.onSearchItems();
//                     },
//                     onChanged: (val) {
//                       controller.checkSearch(val);
//                     },
//                     onPressedIconFavorite: () {
//                       Get.offAllNamed(AppRoute.homepage);
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   HandlingDataView(
//                       statusRequest: controller.statusRequest,
//                       widget: GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemCount: controller.data.length,
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                                 crossAxisCount: 2, childAspectRatio: 0.7),
//                         itemBuilder: (context, index) {
//                           return CustomListFavoriteItems(
//                               itemsModel: controller.data[index]);
//                         },
//                       ))
//                 ]))),
//       ),
//     );
//   }
// }
