import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/mahasiswa_model.dart';
import '../../../data/services/mahasiswa_api_service.dart';
import '../../../routes/app_pages.dart';

class DetailMahasiswaController extends GetxController {
  final MahasiswaApiService _mahasiswaApiService =
      Get.find<MahasiswaApiService>();

  final nimController = TextEditingController();
  final namaController = TextEditingController();
  final jurusanController = TextEditingController();
  final angkatanController = TextEditingController();
  final alamatController = TextEditingController();
  final noHpController = TextEditingController();
  final emailController = TextEditingController();

  final mahasiswa = Rxn<MahasiswaModel>();
  final isLoading = false.obs;
  final isSaving = false.obs;
  final isDeleting = false.obs;
  final isEditing = false.obs;
  final errorMessage = ''.obs;

  int get id => int.tryParse(Get.parameters['id'] ?? '') ?? 0;

  @override
  void onInit() {
    super.onInit();
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    if (id == 0) {
      errorMessage.value = 'ID mahasiswa tidak valid.';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await _mahasiswaApiService.getMahasiswaById(id);
      mahasiswa.value = result;
      _fillForm(result);
    } catch (error) {
      errorMessage.value = error.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateMahasiswa() async {
    if (!_isFormValid) {
      _showMessage('Semua field wajib diisi.');
      return;
    }

    try {
      isSaving.value = true;
      final result = await _mahasiswaApiService.updateMahasiswa(
        id: id,
        payload: _payload,
      );
      mahasiswa.value = result;
      _fillForm(result);
      isEditing.value = false;
      Get.snackbar('Berhasil', 'Data mahasiswa berhasil diperbarui.');
      Get.offAllNamed(Routes.home);
    } catch (error) {
      _showMessage(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> delete() async {
    try {
      isDeleting.value = true;
      await _mahasiswaApiService.deleteMahasiswa(id);
      Get.back(result: true);
      Get.snackbar('Berhasil', 'Data mahasiswa berhasil dihapus.');
    } catch (error) {
      _showMessage(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      isDeleting.value = false;
    }
  }

  void toggleEdit() {
    final current = mahasiswa.value;
    if (current == null) return;

    if (isEditing.value) {
      _fillForm(current);
    }
    isEditing.toggle();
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

  void _fillForm(MahasiswaModel data) {
    nimController.text = data.nim;
    namaController.text = data.nama;
    jurusanController.text = data.jurusan;
    angkatanController.text = data.angkatan;
    alamatController.text = data.alamat;
    noHpController.text = data.noHp;
    emailController.text = data.email;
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
