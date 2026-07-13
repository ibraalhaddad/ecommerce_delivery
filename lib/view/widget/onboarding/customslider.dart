import 'package:deliveryapp/controller/onboarding_controller.dart';
import 'package:deliveryapp/core/constant/color.dart';
import 'package:deliveryapp/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSliderOnBoarding extends GetView<OnBoardingControllerImp> {
  const CustomSliderOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemCount: onBoardingList.length,
      itemBuilder: (context, i) => Column(
        children: [
          // SizedBox(
          //   height: 80,
          // ),
          Image.asset(
            onBoardingList[i].image!,
            // height: 230,
            height: Get.width / 1.3,
            // width: 200,
            // fit: BoxFit.fill,
          ),
          const SizedBox(height: 80),
          Text(onBoardingList[i].title!,
              style:
                  // Theme.of(context).textTheme.headlineLarge,
                  const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: AppColor.black)),
          const SizedBox(height: 20),
          Container(
              alignment: Alignment.center,
              width: double.infinity,
              child: Text(
                onBoardingList[i].body!,
                textAlign: TextAlign.center,
                style:
                    // Theme.of(context).textTheme.bodyLarge,
                    const TextStyle(
                        height: 2,
                        color: AppColor.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 14),
              )),
        ],
      ),
    );
  }
}

// class CustomSliderOnBoarding extends GetView<OnBoardingControllerImp> {
//   const CustomSliderOnBoarding({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return PageView.builder(
//         controller: controller.pageController,
//         onPageChanged: (val) {
//           controller.onPageChanged(val);
//         },
//         itemCount: onBoardingList.length,
//         itemBuilder: (context, i) => Column(
//               children: [
//                 Image.asset(
//                   onBoardingList[i].image!,
//                   // width: ,
//                   height: Get.width / 1.3,
//                   fit: BoxFit.fill,
//                 ),
//                 const SizedBox(height: 60),
//                 Text(onBoardingList[i].title!,
//                     style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 22,
//                         color: AppColor.black)),
//                 const SizedBox(height: 20),
//                 Container(
//                     width: double.infinity,
//                     alignment: Alignment.center,
//                     child: Text(
//                       onBoardingList[i].body!,
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                           height: 2,
//                           color: AppColor.grey,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14),
//                     )),
//               ],
//             ));
//   }
// }
