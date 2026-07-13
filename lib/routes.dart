import 'package:deliveryapp/core/constant/routes.dart';
import 'package:deliveryapp/core/middleware/mymiddleware.dart';
import 'package:deliveryapp/view/screen/address/add.dart';
import 'package:deliveryapp/view/screen/address/adddetails.dart';
import 'package:deliveryapp/view/screen/address/view.dart';
import 'package:deliveryapp/view/screen/auth/forgetpassword/forgetpassword.dart';
import 'package:deliveryapp/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:deliveryapp/view/screen/auth/forgetpassword/success_resetpassword.dart';
import 'package:deliveryapp/view/screen/auth/forgetpassword/verifycode.dart';
import 'package:deliveryapp/view/screen/auth/login.dart';
import 'package:deliveryapp/view/screen/auth/signup.dart';
import 'package:deliveryapp/view/screen/auth/success_signup.dart';
import 'package:deliveryapp/view/screen/auth/verifycodesignup.dart';
import 'package:deliveryapp/view/screen/cart.dart';
import 'package:deliveryapp/view/screen/checkout.dart';
import 'package:deliveryapp/view/screen/home.dart';
import 'package:deliveryapp/view/screen/homescreen.dart';
import 'package:deliveryapp/view/screen/items.dart';
import 'package:deliveryapp/view/screen/language.dart';
import 'package:deliveryapp/view/screen/myfavorite.dart';
import 'package:deliveryapp/view/screen/offers.dart';
import 'package:deliveryapp/view/screen/onboarding.dart';
import 'package:deliveryapp/view/screen/orders/archive.dart';
import 'package:deliveryapp/view/screen/orders/details.dart';
import 'package:deliveryapp/view/screen/orders/pending.dart';
import 'package:deliveryapp/view/screen/orders/tracking.dart';
import 'package:deliveryapp/view/screen/productdetails.dart';
// import 'package:deliveryapp/core/middleware/mymiddleware.dart';
// import 'package:deliveryapp/test_view.dart';
// import 'package:deliveryapp/view/screen/address/add.dart';
// import 'package:deliveryapp/view/screen/address/adddetails.dart';
// import 'package:deliveryapp/view/screen/address/view.dart';
// import 'package:deliveryapp/view/screen/auth/forgetpassword/forgetpassword.dart';
// import 'package:deliveryapp/view/screen/auth/login.dart';
// import 'package:deliveryapp/view/screen/auth/forgetpassword/resetpassword.dart';
// import 'package:deliveryapp/view/screen/auth/signup.dart';
// import 'package:deliveryapp/view/screen/auth/forgetpassword/success_resetpassword.dart';
// import 'package:deliveryapp/view/screen/auth/success_signup.dart';
// import 'package:deliveryapp/view/screen/auth/forgetpassword/verifycode.dart';
// import 'package:deliveryapp/view/screen/auth/verifycodesignup.dart';
// import 'package:deliveryapp/view/screen/cart.dart';
// import 'package:deliveryapp/view/screen/checkout.dart';
// import 'package:deliveryapp/view/screen/homescreen.dart';
// import 'package:deliveryapp/view/screen/items.dart';
// import 'package:deliveryapp/view/screen/language.dart';
// import 'package:deliveryapp/view/screen/myfavorite.dart';
// import 'package:deliveryapp/view/screen/onboarding.dart';
// import 'package:deliveryapp/view/screen/orders/archive.dart';
// import 'package:deliveryapp/view/screen/orders/details.dart';
// import 'package:deliveryapp/view/screen/orders/pending.dart';
// import 'package:deliveryapp/view/screen/productdetails.dart';
// import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:path/path.dart';
// Map<String, Widget Function(BuildContext)> routes = {
//   // AppRoute.test:(context)=>const Test(),
//   AppRoute.login: (context) => const Login(),
//   AppRoute.signUp: (context) => const SignUp(),
//   AppRoute.onBoarding: (context) => const OnBoarding(),
//   AppRoute.forgetPassword: (context) => const ForgetPassword(),
//   AppRoute.verfiyCode: (context) => const VerfiyCode(),
//   AppRoute.resetPassword: (context) => const ResetPassword(),
//   AppRoute.successResetpassword: (context) => const SuccessResetPassword(),
//   AppRoute.successSignUp: (context) => const SuccessSignUp(),
//   AppRoute.verfiyCodeSignUp:(context) => const VerfiyCodeSignUp()
// };

List<GetPage<dynamic>>? routes = [
  GetPage(
      name: "/", page: () => const Language(), middlewares: [MyMiddleWare()]),

  // GetPage(name: "/", page: () => const HomePage()),
  // GetPage(name: AppRoute.cart, page: () => const Cart()),
// //  Auth
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.signUp, page: () => const SignUp()),
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoute.verfiyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoute.resetPassword, page: () => const ResetPassword()),
  GetPage(
      name: AppRoute.successResetpassword,
      page: () => const SuccessResetPassword()),
  GetPage(name: AppRoute.successSignUp, page: () => const SuccessSignUp()),
  GetPage(name: AppRoute.onBoarding, page: () => const OnBoarding()),
  GetPage(
      name: AppRoute.verfiyCodeSignUp, page: () => const VerfiyCodeSignUp()),
  //
  //?add
  GetPage(name: AppRoute.home, page: () => const HomePage()),
//?add
  GetPage(name: AppRoute.homepage, page: () => const HomeScreen()),
  // GetPage(name: AppRoute.items, page: () => const Items()),
  // GetPage(name: AppRoute.productdetails, page: () => const ProductDetails()),
  // GetPage(name: AppRoute.myfavroite, page: () => const MyFavorite()),

  GetPage(name: AppRoute.addressview, page: () => const AddressView()),
  GetPage(name: AppRoute.addressadd, page: () => const AddressAdd()),
  // GetPage(name: AppRoute.checkout, page: () => const Checkout()),
  GetPage(name: AppRoute.orderspending, page: () => const OrdersPending()),
  GetPage(name: AppRoute.ordersarchive, page: () => const OrdersArchiveView()),
  GetPage(name: AppRoute.ordersdetails, page: () => const OrdersDetails()),
  GetPage(name: AppRoute.orderstracking, page: () => const OrdersTracking()),
  // GetPage(name: AppRoute.offers, page: () => const OffersView()),
  GetPage(
      name: AppRoute.addressadddetails, page: () => const AddressAddDetails()),
  GetPage(
      name: AppRoute.addressadddetails, page: () => const AddressAddDetails()),
];
