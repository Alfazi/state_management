import 'package:get/get.dart';
import 'package:state_management/data/models/province_response.dart';
import 'package:state_management/data/repositories/province_repository.dart';

class ProvinceController extends GetxController {
  final ProvinceRepository provinceRepository;

  ProvinceController(this.provinceRepository);

  final provinces = <ProvinceResponse>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getProvinces();
  }

  Future<void> getProvinces() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final provinceList = await provinceRepository.getProvinces();
      provinces.value = provinceList;
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
