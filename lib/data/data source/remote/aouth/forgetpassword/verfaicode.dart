import 'package:Medical/core/class/crud.dart';
import 'package:Medical/link_api.dart';

class Verfaicode_Data {
  Crud crud;

  Verfaicode_Data(this.crud);

  postData(String email, String otp) async {
    var response = await crud.PostData(Applink.verfaicode, {
      "email": email,
      "otp": otp,
    });

    return response.fold((l) => l, (r) => r);
  }
}
