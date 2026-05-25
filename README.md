# Mahasiswa

Aplikasi Flutter dengan autentikasi Firebase dan state management GetX.

## Setup Firebase

1. Login ke Firebase CLI:
   ```bash
   firebase login
   ```
2. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
3. Dari root project, jalankan:
   ```bash
   flutterfire configure
   ```
   Perintah ini akan membuat file `lib/firebase_options.dart` asli dan menghubungkan app ke project Firebase kamu.
4. Di Firebase Console, buka **Authentication > Sign-in method** lalu aktifkan **Email/Password**.
5. Jalankan app:
   ```bash
   flutter run
   ```

## Fitur Auth

- Login email/password
- Register akun baru
- Forgot password via email reset
- Logout
- Routing menggunakan GetX
"# mahasiswa" 
