// import 'package:ecommercecourse/core/class/crud.dart';
// import 'package:ecommercecourse/linkapi.dart';
//
import 'package:deliveryapp/core/class/crud.dart';
import 'package:deliveryapp/linkapi.dart';

class SignupData {
  Crud crud;
  SignupData(this.crud);
  postdata(String username, String password, String email, String phone) async {
    var response = await crud.postData(AppLink.signUp, {
      "username": username,
      "password": password,
      "email": email,
      "phone": phone,
    });
    return response.fold((l) => l, (r) => r);
  }
}
