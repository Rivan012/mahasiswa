import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/auth_service.dart';

class GuestMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final isLoggedIn = Get.find<AuthService>().currentUser != null;

    if (isLoggedIn) {
      return const RouteSettings(name: '/home');
    }

    return null;
  }
}
