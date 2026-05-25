import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../widgets/main_bottom_navigation.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mahasiswa')),
      body: const _MahasiswaList(),
      bottomNavigationBar: const MainBottomNavigation(currentIndex: 0),
    );
  }
}

class _MahasiswaList extends GetView<HomeController> {
  const _MahasiswaList();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.errorMessage.value.isNotEmpty) {
        return _ErrorState(
          message: controller.errorMessage.value,
          onRetry: controller.fetchMahasiswa,
        );
      }

      if (controller.mahasiswa.isEmpty) {
        return RefreshIndicator(
          onRefresh: controller.fetchMahasiswa,
          child: ListView(
            children: const [
              SizedBox(height: 160),
              Center(child: Text('Data mahasiswa kosong.')),
            ],
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: controller.fetchMahasiswa,
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: controller.mahasiswa.length,
          separatorBuilder: (context, index) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final item = controller.mahasiswa[index];

            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  backgroundColor: _avatarColor(context, index),
                  child: Text('${index + 1}'),
                ),
                title: Text(
                  item.nama,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('NIM: ${item.nim}'),
                    Text('${item.jurusan} - Angkatan ${item.angkatan}'),
                    Text(item.email),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right),
                isThreeLine: true,
                onTap: () => Get.toNamed(
                  Routes.detailMahasiswaById(item.id),
                )?.then((_) => controller.fetchMahasiswa()),
              ),
            );
          },
        ),
      );
    });
  }

  Color _avatarColor(BuildContext context, int index) {
    final scheme = Theme.of(context).colorScheme;
    final colors = [
      scheme.primaryContainer,
      scheme.secondaryContainer,
      scheme.tertiaryContainer,
      scheme.surfaceContainerHighest,
    ];
    return colors[index % colors.length];
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
