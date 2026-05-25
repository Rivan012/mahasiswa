import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/mahasiswa_model.dart';
import '../../../data/services/mahasiswa_api_service.dart';
import '../../../routes/app_pages.dart';

class AddMahasiswaController extends GetxController {
  final MahasiswaApiService _mahasiswaApiService =
      Get.find<MahasiswaApiService>();

  final nimController = TextEditingController();
  final namaController = TextEditingController();
  final jurusanController = TextEditingController();
  final angkatanController = TextEditingController();
  final alamatController = TextEditingController();
  final noHpController = TextEditingController();
  final emailController = TextEditingController();

  final isLoading = false.obs;

  Future<void> submit() async {
    if (!_isFormValid) {
      _showMessage('Semua field wajib diisi.');
      return;
    }

    try {
      isLoading.value = true;
      await _mahasiswaApiService.createMahasiswa(_payload);
      Get.snackbar('Berhasil', 'Data mahasiswa berhasil ditambahkan.');
      Get.offAllNamed(Routes.home);
    } catch (error) {
      _showMessage(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  bool get _isFormValid {
    return [
      nimController,
      namaController,
      jurusanController,
      angkatanController,
      alamatController,
      noHpController,
      emailController,
    ].every((controller) => controller.text.trim().isNotEmpty);
  }

  MahasiswaPayload get _payload {
    return MahasiswaPayload(
      nim: nimController.text.trim(),
      nama: namaController.text.trim(),
      jurusan: jurusanController.text.trim(),
      angkatan: angkatanController.text.trim(),
      alamat: alamatController.text.trim(),
      noHp: noHpController.text.trim(),
      email: emailController.text.trim(),
    );
  }

  void _showMessage(String message) {
    Get.snackbar('Perhatian', message, snackPosition: SnackPosition.BOTTOM);
  }

  @override
  void onClose() {
    nimController.dispose();
    namaController.dispose();
    jurusanController.dispose();
    angkatanController.dispose();
    alamatController.dispose();
    noHpController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
