import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_pages.dart';
import '../services/auth_service.dart';

class MainBottomNavigation extends StatelessWidget {
  const MainBottomNavigation({required this.currentIndex, super.key});

  final int currentIndex;

  Future<void> _handleTap(int index) async {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        await Get.offAllNamed(Routes.home);
        return;
      case 1:
        await Get.toNamed(Routes.addMahasiswa);
        return;
      case 2:
        await Get.find<AuthService>().logout();
        await Get.offAllNamed(Routes.login);
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: _handleTap,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_circle_outline),
          label: 'Tambah',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Logout'),
      ],
    );
  }
}
