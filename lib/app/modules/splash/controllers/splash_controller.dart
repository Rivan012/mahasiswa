import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../services/auth_service.dart';

class SplashController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  @override
  void onReady() {
    super.onReady();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future<void>.delayed(const Duration(seconds: 2));

    if (_authService.currentUser == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    Get.offAllNamed(Routes.home);
  }
}
