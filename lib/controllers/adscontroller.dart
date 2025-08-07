import 'package:get/get.dart';

class AdsController extends GetxController {
  RxBool isloading = false.obs;
  RxInt page = 1.obs;

  incrementPage() {
    page.value++;
  }

  isloadingAds() {
    isloading.value = true;
  }
}
