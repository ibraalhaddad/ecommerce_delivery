import 'package:deliveryapp/bindings/intialbindings.dart';
import 'package:deliveryapp/core/localization/changelocal.dart';
import 'package:deliveryapp/core/localization/translation.dart';
import 'package:deliveryapp/core/services/services.dart';
import 'package:deliveryapp/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      locale: controller.language,
      theme: controller.appTheme,
      initialBinding: InitialBindings(),
      // home: const Language(),
      // routes: routes,
      getPages: routes,
    );
  }
}
