part of 'app_pages.dart';
// DO NOT EDIT. This is code generated via package:get_cli/get_cli.dart

abstract class Routes {
  Routes._();
  static const root = _Paths.root;
  static const splash = _Paths.splash;
  static const login = _Paths.login;
  static const register = _Paths.register;
  static const forgotPassword = _Paths.forgotPassword;
  static const home = _Paths.home;
  static const addMahasiswa = _Paths.addMahasiswa;
  static const detailMahasiswa = _Paths.detailMahasiswa;

  static String detailMahasiswaById(int id) => '/detail-mahasiswa/$id';
}

abstract class _Paths {
  _Paths._();
  static const root = '/';
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const addMahasiswa = '/add-mahasiswa';
  static const detailMahasiswa = '/detail-mahasiswa/:id';
}
