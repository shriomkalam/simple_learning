import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:staffin/app/modules/baseroute/BaseRoute.dart';

import '../baseroute/BaseRoute.dart';
import 'splash_controller.dart';

class SplashView extends BaseRoute {
  SplashView({Key? key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.red.shade900,
        // appBar: AppBar(
        //   title: const Text('Splash View'),
        //   centerTitle: true,
        // ),
        body: GetBuilder<SplashController>(
          builder: (controller) {
            return const Center(
              child: Text(
                "Self Learning App",
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ));
  }
}
