import 'package:get/get.dart';

import '../data/services/mahasiswa_api_service.dart';
import '../services/auth_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.put<MahasiswaApiService>(
      MahasiswaApiService(Get.find<AuthService>()),
      permanent: true,
    );
  }
}
