import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/mahasiswa_form.dart';
import '../controllers/detail_mahasiswa_controller.dart';

class DetailMahasiswaView extends GetView<DetailMahasiswaController> {
  const DetailMahasiswaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mahasiswa'),
        centerTitle: true,
        actions: [
          Obx(
            () => IconButton(
              onPressed: controller.isLoading.value
                  ? null
                  : controller.toggleEdit,
              icon: Icon(controller.isEditing.value ? Icons.close : Icons.edit),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: controller.fetchDetail,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              MahasiswaForm(
                enabled: controller.isEditing.value,
                nimController: controller.nimController,
                namaController: controller.namaController,
                jurusanController: controller.jurusanController,
                angkatanController: controller.angkatanController,
                alamatController: controller.alamatController,
                noHpController: controller.noHpController,
                emailController: controller.emailController,
              ),
              const SizedBox(height: 8),
              if (controller.isEditing.value)
                _EditActions(controller: controller)
              else
                _ViewActions(controller: controller),
            ],
          ),
        );
      }),
    );
  }
}

class _EditActions extends StatelessWidget {
  const _EditActions({required this.controller});

  final DetailMahasiswaController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: controller.isSaving.value
                  ? null
                  : controller.toggleEdit,
              child: const Text('Batal'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: controller.isSaving.value
                  ? null
                  : controller.updateMahasiswa,
              icon: controller.isSaving.value
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: const Text('Update'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewActions extends StatelessWidget {
  const _ViewActions({required this.controller});

  final DetailMahasiswaController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: controller.isDeleting.value ? null : controller.delete,
          icon: controller.isDeleting.value
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.delete_outline),
          label: const Text('Hapus'),
        ),
      ),
    );
  }
}
