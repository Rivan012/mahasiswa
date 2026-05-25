import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;

  @override
  void onReady() {
    super.onReady();
    if (_authService.currentUser != null) {
      Get.offAllNamed(Routes.home);
    }
  }

  Future<void> login() async {
    if (!_isValidEmail(emailController.text) ||
        passwordController.text.isEmpty) {
      _showMessage('Email dan password wajib diisi.');
      return;
    }

    await _runAuthAction(() async {
      await _authService.login(
        email: emailController.text,
        password: passwordController.text,
      );
      Get.offAllNamed(Routes.home);
    });
  }

  Future<void> register() async {
    if (!_isValidEmail(emailController.text)) {
      _showMessage('Masukkan email yang valid.');
      return;
    }
    if (passwordController.text.length < 6) {
      _showMessage('Password minimal 6 karakter.');
      return;
    }
    if (passwordController.text != confirmPasswordController.text) {
      _showMessage('Konfirmasi password belum sama.');
      return;
    }

    await _runAuthAction(() async {
      await _authService.register(
        email: emailController.text,
        password: passwordController.text,
      );
      Get.offAllNamed(Routes.home);
    });
  }

  Future<void> sendResetPasswordEmail() async {
    if (!_isValidEmail(emailController.text)) {
      _showMessage('Masukkan email yang valid.');
      return;
    }

    await _runAuthAction(() async {
      await _authService.sendPasswordResetEmail(emailController.text);
      Get.snackbar(
        'Email terkirim',
        'Link reset password sudah dikirim ke email kamu.',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    });
  }

  Future<void> _runAuthAction(Future<void> Function() action) async {
    try {
      isLoading.value = true;
      await action();
    } on FirebaseAuthException catch (error) {
      _showMessage(_mapFirebaseError(error));
    } catch (_) {
      _showMessage('Terjadi kesalahan. Coba lagi sebentar.');
    } finally {
      isLoading.value = false;
    }
  }

  bool _isValidEmail(String email) => GetUtils.isEmail(email.trim());

  String _mapFirebaseError(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'user-not-found':
        return 'Akun dengan email ini belum terdaftar.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau password salah.';
      case 'email-already-in-use':
        return 'Email ini sudah digunakan.';
      case 'weak-password':
        return 'Password terlalu lemah.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi nanti.';
      default:
        return error.message ?? 'Autentikasi gagal.';
    }
  }

  void _showMessage(String message) {
    Get.snackbar('Perhatian', message, snackPosition: SnackPosition.BOTTOM);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
