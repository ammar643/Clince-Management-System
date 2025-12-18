import 'package:Medical/core/class/crud.dart';
import 'package:Medical/link_api.dart';

class Logindata {
  Crud crud;

  Logindata(this.crud);

  postData(String email, String password) async {
    var response = await crud.PostData(Applink.login, {
      "email": email,
      "password": password,
    });

    return response.fold((l) => l, (r) => r);
  }
}
