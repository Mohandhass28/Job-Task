import 'package:flutter_application/firebase/firebase_db.dart';
import 'package:flutter_application/presentation/home/model/home_model.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxList<HomeModel> homeModel = <HomeModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    await getData();
    isLoading.value = false;
  }

  Future<void> getData() async {
    try {
      final data = await FireBaseDBUtils.getData(collectionName: "sessions");
      homeModel.clear();
      if (data.docs.isNotEmpty) {
        for (var element in data.docs) {
          homeModel.add(HomeModel.fromMap(element.data()));
        }
      }
    } catch (e) {
      print(e);
    }
  }
}
