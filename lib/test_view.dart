import 'package:deliveryapp/controller/test_controller.dart';
import 'package:deliveryapp/core/class/handlingdataview.dart';
import 'package:deliveryapp/core/class/statusrequest.dart';
import 'package:deliveryapp/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TestView extends StatelessWidget {
  const TestView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(TestController());
    return Scaffold(
      // bottomNavigationBar: Container(
      //     padding: const EdgeInsets.symmetric(horizontal: 20),
      //     child: MaterialButton(
      //       color: AppColor.secondColor,
      //       textColor: Colors.white,
      //       onPressed: () {},
      //       child: const Text("CheckOut",
      //           style: TextStyle(
      //               color: Colors.white,
      //               fontWeight: FontWeight.bold,
      //               fontSize: 18)),
      //     )),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.grey[50],
        elevation: 0.0,
        title:
            // const Text('Checkout',
            const Text('Test',
                style: TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 22)),
      ),
      body: GetBuilder<TestController>(builder: (controller) {
        return HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: ListView.builder(
                itemCount: controller.data.length,
                itemBuilder: (context, index) {
                  return Text("${controller.data}");
                }));

        // if (controller.statusRequest == StatusRequest.loading) {
        //   return const Center(
        //     child: Text('loading'),
        //   );
        // } else if (controller.statusRequest == StatusRequest.offlinefailure) {
        //   return const Center(
        //     child: Text("offlin failure"),
        //   );
        // } else if (controller.statusRequest == StatusRequest.serverfailure) {
        //   return const Center(
        //     child: Text("serverfailure"),
        //   );
        // } else if (controller.statusRequest == StatusRequest.failure) {
        //   return const Center(
        //     child: Text("noData"),

        //   );
        // } else {
        //   return
        // }
      }),
//       body: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: ListView(children: [
//             const Text("Choose Payment Method",
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, color: AppColor.secondColor)),
//             const SizedBox(height: 10),
//             Container(
//                 width: double.infinity,
//                 margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20),
//                     color: AppColor.secondColor),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                 child: const Text("Cash",
//                     style: TextStyle(
//                         color: Colors.white,
//                         height: 1,
//                         fontWeight: FontWeight.bold))),
//             Container(
//                 width: double.infinity,
//                 margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20),
//                     color: AppColor.thirdColor),
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                 child: const Text("Payment Card",
//                     style: TextStyle(
//                         color: AppColor.secondColor,
//                         height: 1,
//                         fontWeight: FontWeight.bold))),
//             SizedBox(height: 20),
//
//             const Text("Choose Type Delivery",
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, color: AppColor.secondColor)),
//             SizedBox(height: 10),
//
//             Row(
//               children: [
//                 Container(
//                     height: 100,
//                     width: 100,
//                     decoration: BoxDecoration(
//                         color: AppColor.secondColor,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: AppColor.primaryColor)),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(AppImageAsset.deliveryImage2,
//                             width: 40, color: Colors.white),
//                         Text(
//                           "توصيل",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         )
//                       ],
//                     )),
//                 SizedBox(width: 10),
//                 Container(
//                     // padding: EdgeInsets.all(20),
//                     height: 100,
//                     width: 100,
//                     decoration: BoxDecoration(
//                         // color: AppColor.thirdColor,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: AppColor.primaryColor)),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(AppImageAsset.drivethruImage, width: 40),
//                         Text("استلام")
//                       ],
//                     ))
//               ],
//             ),
//             SizedBox(height: 20),
//
//             const Text("Shipping Address",
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, color: AppColor.secondColor)),
//             SizedBox(height: 10),
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20)),
//               child: Container(
//                   decoration:
//                       BoxDecoration(borderRadius: BorderRadius.circular(20)),
//                   padding: EdgeInsets.all(10),
//                   child: ListTile(
//                     title: Text("Home",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     subtitle: Text("Damascus Street One"),
//                   )),
//             ),
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20)),
//               child: Container(
//                   decoration:
//                       BoxDecoration(borderRadius: BorderRadius.circular(20)),
//                   padding: EdgeInsets.all(10),
//                   child: ListTile(
//                     title: Text("Office",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     subtitle: Text("Hama Street Two"),
//                   )),
//             )
//
//             // Spacer(),
//
//             // Card(child: Container(
//             //   decoration: BoxDecoration(
//             //     border: Border.all(color: AppColor.primaryColor)
//             //   ),
//             //   height: 200 , width: double.infinity),)
//           ])),
    );
  }
}
