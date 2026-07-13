import 'package:cached_network_image/cached_network_image.dart';
import 'package:deliveryapp/controller/favorite_controller.dart';
import 'package:deliveryapp/controller/items_controller.dart';
import 'package:deliveryapp/core/constant/color.dart';
import 'package:deliveryapp/core/constant/imageasset.dart';
import 'package:deliveryapp/core/functions/translatefatabase.dart';
import 'package:deliveryapp/data/model/itemsmodel.dart';
import 'package:deliveryapp/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListItems extends GetView<ItemsControllerImp> {
  final ItemsModel itemsModel;
  // final bool active;
  const CustomListItems({super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          controller.goToPageProductDetails(itemsModel);
        },
        child: Card(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Hero(
                        tag: "${itemsModel.itemsId}",
                        child: CachedNetworkImage(
                          imageUrl:
                              "${AppLink.imagestItems}/${itemsModel.itemsImage!}",
                          height: 100,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Text(
                            translateDatabase(
                                itemsModel.itemsNameAr, itemsModel.itemsName),
                            style: const TextStyle(
                                color: AppColor.black,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                      ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     const Text("Rating 3.5 ",
                      //         textAlign: TextAlign.center),
                      //     Container(
                      //       alignment: Alignment.bottomCenter,
                      //       height: 22,
                      //       child: Row(
                      //         children: [
                      //           ...List.generate(
                      //               5,
                      //               (index) => const Icon(
                      //                     Icons.star,
                      //                     size: 15,
                      //                   ))
                      //         ],
                      //       ),
                      //     )
                      //   ],
                      // ),
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 5),
                            child: Icon(
                              Icons.timer_sharp,
                              color: AppColor.grey,
                            ),
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Text(
                            "${controller.deliverytime} Minutes",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: "sans"),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${itemsModel.itemsPrice} \$",
                              style: const TextStyle(
                                  color: AppColor.primaryColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "sans")),
                          GetBuilder<FavoriteController>(
                              builder: (controller) => IconButton(
                                  onPressed: () {
                                    if (controller
                                            .isFavorite[itemsModel.itemsId] ==
                                        1) {
                                      controller.setFavorite(
                                          itemsModel.itemsId, 0);
                                      controller.removeFavorite(
                                          itemsModel.itemsId.toString()!);
                                    } else {
                                      controller.setFavorite(
                                          itemsModel.itemsId, 1);
                                      controller.addFavorite(
                                          itemsModel.itemsId.toString()!);
                                    }
                                  },
                                  icon: Icon(
                                    controller.isFavorite[itemsModel.itemsId] ==
                                            1
                                        ? Icons.favorite
                                        : Icons.favorite_border_outlined,
                                    color: AppColor.primaryColor,
                                  )))
                        ],
                      )
                    ]),
              ),
              if (itemsModel.itemsDiscount != 0)
                Positioned(
                    top: 4,
                    left: 4,
                    child: Image.asset(
                      AppImageAsset.saleOne,
                      width: 40,
                    ))
            ],
          ),
        ));
  }
}
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// // logical thinking
//
//   // GetBuilder<FavoriteController>(
//   //                         builder: (controller) => IconButton(
//   //                             onPressed: () {
//   //                                 if (controller.isFavorite[itemsModel.itemsId] == "1" ) {
//   //                                   controller.setFavorite(
//   //                                       itemsModel.itemsId, "0");
//   //                                 } else {
//   //                                   controller.setFavorite(
//   //                                       itemsModel.itemsId, "1");
//   //                                 }
//   //                             },
//   //                             icon: Icon(
//   //                               controller.isFavorite[itemsModel.itemsId] == "1"
//   //                                   ? Icons.favorite
//   //                                   : Icons.favorite_border_outlined,
//   //                               color: AppColor.primaryColor,
//   //                             )))