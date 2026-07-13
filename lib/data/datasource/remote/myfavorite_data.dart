import 'package:deliveryapp/core/class/crud.dart';
import 'package:deliveryapp/linkapi.dart';

class MyFavoriteData {
  Crud crud;
  MyFavoriteData(this.crud);
  getData(int id) async {
    var response =
        await crud.postData(AppLink.favoriteView, {"id": id.toString()});
    return response.fold((l) => l, (r) => r);
  }

  deleteData(int id) async {
    var response =
        await crud.postData(AppLink.deletefromfavroite, {"id": id.toString()});
    return response.fold((l) => l, (r) => r);
  }
}
