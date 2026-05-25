import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/auth_service.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final isLoggedIn = Get.find<AuthService>().currentUser != null;

    if (!isLoggedIn) {
      return const RouteSettings(name: '/login');
    }

    return null;
  }
}
