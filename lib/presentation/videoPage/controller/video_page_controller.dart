import 'dart:async';

import 'package:flutter_application/firebase/firebase_db.dart';
import 'package:flutter_application/presentation/home/controller/home_controller.dart';
import 'package:flutter_application/presentation/home/model/home_model.dart';
import 'package:get/get.dart';

class VideoPageController extends GetxController {
  RxBool isLoading = false.obs;
  Rx<Duration> duration = Duration(seconds: 0).obs;

  @override
  void onInit() {
    super.onInit();
    updateDuration();
  }

  Future<void> updateSessionDuration({
    required String docId,
    required String data,
  }) async {
    isLoading.value = true;
    final HomeController homePageController = Get.find();

    await FireBaseDBUtils.updateData(
          collectionName: "sessions",
          docId: docId,
          data: {"duration": data.toString()},
        )
        .then((value) async {
          await homePageController.loadData();
        })
        .onError((error, stackTrace) {});
    isLoading.value = false;
  }

  Future<void> updateDuration() async {
    Timer.periodic(
      Duration(seconds: 1),
      (timer) {
        duration.value = Duration(seconds: duration.value.inSeconds + 1);
      },
    );
  }
}
