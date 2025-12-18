import 'package:Medical/controller/onbording_controler.dart';
import 'package:Medical/core/constant/color.dart';
import 'package:Medical/core/constant/routes.dart';

import 'package:Medical/view/widget/onbording/custombottom.dart';
import 'package:Medical/view/widget/onbording/customclipar.dart';
import 'package:Medical/view/widget/onbording/OnboardingProgressPainter.dart';
import 'package:Medical/view/widget/onbording/dotcontrolere.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class onBording extends StatelessWidget {
  const onBording({super.key});

  @override
  Widget build(BuildContext context) {
    //  Get.put(OnbordingcontrolerImp());

    Get.put(OnbordingcontrolerImp());

    return Scaffold(
        backgroundColor: AppColor.backgroundColor,
        body: SafeArea(
          child: Stack(
            children: [
            const  Column(children: [
                Expanded(
                  flex: 4,
                  child: Slidercustomonbording(),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Dotcontroleronpording(),
                      Custombuttenonbording(),
                    ],
                  ),
                ),
              ]),
              Positioned(
                top: 10,
                left: 10,
                child: GetBuilder<OnbordingcontrolerImp>(
                  builder: (controller) {
                    int current = controller.currenpage + 1;

                    return SizedBox(
                      width: 50,
                      height: 50,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // دائرة مخصصة
                          CustomPaint(
                            size: const Size(40, 40),
                            painter: OnboardingProgressPainter(
                              currentSection: current,
                              activeColor: AppColor.lightblue,
                              inactiveColor: Colors.grey.shade300,
                            ),
                          ),

                          // الرقم داخل الدائرة ومرفوع قليلاً
                          Transform.translate(
                            offset: const Offset(0, 0),
                            child: Text(
                              '$current/3',
                              style: const TextStyle(
                                // fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                  top: 10,
                  right: 5,
                  child: MaterialButton(
                    onPressed: () {
                      Get.offAllNamed(Approut.login);
                    },
                    child:const Text(
                      "Skip",
                      style: TextStyle(fontSize: 20, color: AppColor.lightblue),
                    ),
                  ))
            ],
          ),
        ));
  }
}
