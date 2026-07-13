import 'package:deliveryapp/core/class/crud.dart';
import 'package:deliveryapp/linkapi.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);
  getData(int id, String userid) async {
    var response = await crud
        .postData(AppLink.items, {"id": id.toString(), "usersid": userid});
    return response.fold((l) => l, (r) => r);
  }
}
