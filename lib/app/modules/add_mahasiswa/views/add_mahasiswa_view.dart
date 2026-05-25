import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/main_bottom_navigation.dart';
import '../../../widgets/mahasiswa_form.dart';
import '../controllers/add_mahasiswa_controller.dart';

class AddMahasiswaView extends GetView<AddMahasiswaController> {
  const AddMahasiswaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Mahasiswa'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: MahasiswaForm(
          nimController: controller.nimController,
          namaController: controller.namaController,
          jurusanController: controller.jurusanController,
          angkatanController: controller.angkatanController,
          alamatController: controller.alamatController,
          noHpController: controller.noHpController,
          emailController: controller.emailController,
        ),
      ),
      bottomNavigationBar: const MainBottomNavigation(currentIndex: 1),
      floatingActionButton: Obx(
        () => FloatingActionButton.extended(
          onPressed: controller.isLoading.value ? null : controller.submit,
          icon: controller.isLoading.value
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.save),
          label: const Text('Simpan'),
        ),
      ),
    );
  }
}
