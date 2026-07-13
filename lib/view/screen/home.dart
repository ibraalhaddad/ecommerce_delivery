import 'package:cached_network_image/cached_network_image.dart';
import 'package:deliveryapp/controller/home_controller.dart';
import 'package:deliveryapp/core/class/handlingdataview.dart';
import 'package:deliveryapp/core/constant/routes.dart';
import 'package:deliveryapp/data/model/itemsmodel.dart';
import 'package:deliveryapp/linkapi.dart';
import 'package:deliveryapp/view/widget/customappbar.dart';
import 'package:deliveryapp/view/widget/home/customcardhome.dart';
import 'package:deliveryapp/view/widget/home/customtitlehome.dart';
import 'package:deliveryapp/view/widget/home/listcategorieshome.dart';
import 'package:deliveryapp/view/widget/home/listitemshome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controllerImp = Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
        builder: (controller) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: ListView(
              children: [
              //   CustomAppBar(
              //     mycontroller: controller.search!,
              //     titleappbar: "Find Product",
              //     // onPressedIcon: () {},
              //     onPressedSearch: () {
              //       controller.onSearchItems();
              //     },
              //     onChanged: (val) {
              //       controller.checkSearch(val);
              //     },
              //     onPressedIconFavorite: () {
              //       Get.toNamed(AppRoute.myfavroite);
              //     },
              //   ),
              //   HandlingDataView(
              //       statusRequest: controller.statusRequest,
              //       widget: !controller.isSearch
              //           ? Column(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 if (controllerImp.settingsdata.isNotEmpty)
              //                   CustomCardHome(
              //                       title: "${controllerImp.titleHomeCard}",
              //                       body: "${controllerImp.bodyHomeCard}"),
              //                 CustomTitleHome(title: "Categories"),
              //                 ListCategoriesHome(),
              //                 CustomTitleHome(title: "Top Selling"),
              //                 ListItemsHome(),
              //                 CustomTitleHome(title: "Offer"),
              //                 ListItemsHome()
              //               ],
              //             )
              //           : ListItemsSearch(listdatamodel: controller.listdata)),
              //   // const CustomTitleHome(title: "Offer"),
              //   // const ListItemsHome()
              ],
            )));
  }
}

// class ListItemsSearch extends GetView<HomeControllerImp> {
//   final List<ItemsModel> listdatamodel;
//   const ListItemsSearch({super.key, required this.listdatamodel});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//         itemCount: listdatamodel.length,
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         itemBuilder: (context, index) {
//           return InkWell(
//             onTap: () {
//               controller.goToPageProductDetails(listdatamodel[index]);
//             },
//             child: Container(
//               margin: const EdgeInsets.symmetric(vertical: 20),
//               child: Card(
//                   child: Container(
//                 padding: EdgeInsets.all(10),
//                 child: Row(
//                   children: [
//                     Expanded(
//                         child: CachedNetworkImage(
//                             imageUrl:
//                                 "${AppLink.imagestItems}/${listdatamodel[index].itemsImage}")),
//                     Expanded(
//                         flex: 2,
//                         child: ListTile(
//                           title: Text(listdatamodel[index].itemsName!),
//                           subtitle: Text(listdatamodel[index].categoriesName!),
//                         )),
//                   ],
//                 ),
//               )),
//             ),
//           );
//         });
//   }
// }
