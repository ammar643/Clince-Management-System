import 'package:Medical/core/class/crud.dart';
import 'package:Medical/link_api.dart';

class ResendCodeData {
  Crud crud;
  ResendCodeData(this.crud);

  Future postData(String email) async {
    var response = await crud.PostData(Applink.resendCode, {
      "email": email,
    });
    return response.fold((l) => l, (r) => r);
  }
}
