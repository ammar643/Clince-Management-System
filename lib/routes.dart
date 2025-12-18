import 'package:Medical/core/constant/routes.dart';

import 'package:Medical/test_view.dart';
import 'package:Medical/view/screen/aouth/forgetpaaword/forgetpassword.dart';
import 'package:Medical/view/screen/aouth/forgetpaaword/resetpassword.dart';
import 'package:Medical/view/screen/aouth/forgetpaaword/sucsseful_Restpassword.dart';
import 'package:Medical/view/screen/aouth/forgetpaaword/verifcode.dart';

import 'package:Medical/view/screen/aouth/login.dart';
import 'package:Medical/view/screen/aouth/sinup.dart';
import 'package:Medical/view/screen/aouth/sucssfulsinup.dart';
import 'package:Medical/view/screen/aouth/verfaicodesinup.dart';

import 'package:Medical/view/screen/onboarding.dart';

import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
// GetPage(name: "/", page: ()=>const onBording(),middlewares:[
// Mymiddleware()
// ] ),

  GetPage(name: "/", page: () => const onBording()),

  GetPage(name: Approut.login, page: () => const login()),
  //GetPage(name: Approut.testview, page: () => const Testview()),

  GetPage(name: Approut.onboarding, page: () => const onBording()),

  GetPage(name: Approut.Sinup, page: () => const Sinup()),

  GetPage(name: Approut.verifcode, page: () => const verfaicode()),

  GetPage(name: Approut.verfaicodesinup, page: () => const Verfaicodesinup()),
  GetPage(name: Approut.Sucssfolsinup, page: () => const Sucssfolsinup()),
  GetPage(name: Approut.forgetpassword, page: () => const Forgetpassword()),

  GetPage(name: Approut.Restpassword, page: () => const Restpassword()),
  GetPage(
      name: Approut.Sucsseful_Restpassword,
      page: () => const Sucssfolrestpassword()),
];
