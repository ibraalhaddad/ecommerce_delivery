// import 'package:deliveryapp/controller/favorite_controller.dart';
// import 'package:deliveryapp/controller/offers_controller.dart';
// import 'package:deliveryapp/core/class/handlingdataview.dart';
// import 'package:deliveryapp/core/constant/routes.dart';
// import 'package:deliveryapp/view/screen/home.dart';
// import 'package:deliveryapp/view/widget/customappbar.dart';
// import 'package:deliveryapp/view/widget/offers/customlistitemsoffers.dart';
// import 'package:flutter/widgets.dart';
// import 'package:get/get.dart';

// class OffersView extends StatelessWidget {
//   const OffersView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     OffersController controller = Get.put(OffersController());
//     FavoriteController controllerFav = Get.put(FavoriteController());
//     return GetBuilder<OffersController>(
//         builder: (controller) => Container(
//           padding: EdgeInsets.symmetric(horizontal: 10),
//           child: ListView(  
//         children:[ CustomAppBar(
//                       mycontroller: controller.search!,
//                     titleappbar: "Find Product",
//                     // onPressedIcon: () {},
//                     onPressedSearch: () {
//                           controller.onSearchItems();
//                     },
//                       onChanged: (val) {
//                         controller.checkSearch(val);
//                       },
//                     onPressedIconFavorite: () {
//                           Get.toNamed(AppRoute.myfavroite);
//                     },
//                   ),
//                   SizedBox(height:20),
//              HandlingDataView(
//                 statusRequest: controller.statusRequest,
//                 widget:
//                  !controller.isSearch
//                           ? ListView.builder(
//                             physics: NeverScrollableScrollPhysics(),
//                             shrinkWrap: true,
//                     itemCount: controller.data.length,
//                     itemBuilder: (context, index) =>
//                         CustomListItemsOffers(itemsModel: controller.data[index]))
//                          :
//                        ListItemsSearch(listdatamodel: controller.listdata)
//                         ),
//                ] ),
//         )
//        );
//   }
// }
