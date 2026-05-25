import 'package:get/get.dart';

import '../../../data/models/mahasiswa_model.dart';
import '../../../data/services/mahasiswa_api_service.dart';

class HomeController extends GetxController {
  final MahasiswaApiService _mahasiswaApiService =
      Get.find<MahasiswaApiService>();

  final mahasiswa = <MahasiswaModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMahasiswa();
  }

  Future<void> fetchMahasiswa() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      mahasiswa.assignAll(await _mahasiswaApiService.getMahasiswa());
    } catch (error) {
      errorMessage.value = error.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }
}
