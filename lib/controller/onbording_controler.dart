import 'package:Medical/core/constant/routes.dart';
import 'package:Medical/core/services/services.dart';
import 'package:Medical/data/data%20source/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class Onbordingcontroler extends GetxController {
  back();
  next();
  onpagechanged(int index);
}

class OnbordingcontrolerImp extends Onbordingcontroler {
  late PageController pageController;
  int currenpage = 0;
  Myservices myservices = Get.find();

  @override
  next() {
    currenpage++;

    if (currenpage > onBordinglist.length - 1) {
      myservices.sharedPreferences.setString("onbording", "1");

      Get.toNamed(Approut.login);

      ;
    } else {
      pageController.animateToPage(currenpage,
          duration: const Duration(microseconds: 900), curve: Curves.easeInOut);
    }
  }

  @override
  onpagechanged(int index) {
    currenpage = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

  @override
  back() {
    currenpage--;

    if (currenpage > onBordinglist.length + 1) {
      myservices.sharedPreferences.setString("onbording", "1");
    } else {
      pageController.animateToPage(currenpage,
          duration: const Duration(microseconds: 900), curve: Curves.easeInOut);
    }
  }
}
