import 'package:deliveryapp/core/class/statusrequest.dart';
import 'package:deliveryapp/core/constant/routes.dart';
import 'package:deliveryapp/core/functions/handingdatacontroller.dart';
import 'package:deliveryapp/core/services/services.dart';
import 'package:deliveryapp/data/datasource/remote/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  LoginData loginData = LoginData(Get.find());

  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController email;
  late TextEditingController password;

  bool isshowpassword = true;

  MyServices myServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }

  @override
  login() async {
    if (formstate.currentState!.validate()) {
      print("Valid");

      statusRequest = StatusRequest.loading;
      update();
      var response = await loginData.postdata(email.text, password.text);
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          // data.addAll(response['data']);
          if (response['data']['delivery_approve'] == 1) {
          myServices.sharedPreferences
              .setInt("id", response['data']['delivery_id']);
          // String userid = myServices.sharedPreferences.getString("id")!;
          myServices.sharedPreferences
              .setString("username", response['data']['delivery_name']);
          myServices.sharedPreferences
              .setString("email", response['data']['delivery_email']);
          myServices.sharedPreferences
              .setString("phone", response['data']['delivery_phone']);
          myServices.sharedPreferences.setString("step", "2");

          // FirebaseMessaging.instance.subscribeToTopic("users");
          // FirebaseMessaging.instance.subscribeToTopic("users${userid}");

          print("=============================== Controller $response ");
          Get.offNamed(AppRoute.homepage);
          }
          else {
              Get.toNamed(AppRoute.verfiyCodeSignUp,
                  arguments: {"email": email.text});
          }
        } else {
          Get.defaultDialog(
              title: "ُWarning", middleText: "Email Or Password Not Correct");
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    } else {
      print("Not Valid");
    }
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRoute.signUp);
  }

  @override
  void onInit() {
    // FirebaseMessaging.instance.getToken().then((value) {
//       print(value);
//       String? token = value;
    // }
// );
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoute.forgetPassword);
  }
}
