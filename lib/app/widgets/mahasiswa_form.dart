import 'package:flutter/material.dart';

class MahasiswaForm extends StatelessWidget {
  const MahasiswaForm({
    required this.nimController,
    required this.namaController,
    required this.jurusanController,
    required this.angkatanController,
    required this.alamatController,
    required this.noHpController,
    required this.emailController,
    this.enabled = true,
    super.key,
  });

  final TextEditingController nimController;
  final TextEditingController namaController;
  final TextEditingController jurusanController;
  final TextEditingController angkatanController;
  final TextEditingController alamatController;
  final TextEditingController noHpController;
  final TextEditingController emailController;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _Field(
              controller: nimController,
              enabled: enabled,
              label: 'NIM',
              keyboardType: TextInputType.number,
            ),
            _Field(controller: namaController, enabled: enabled, label: 'Nama'),
            _Field(
              controller: jurusanController,
              enabled: enabled,
              label: 'Jurusan',
            ),
            _Field(
              controller: angkatanController,
              enabled: enabled,
              label: 'Angkatan',
              keyboardType: TextInputType.number,
            ),
            _Field(
              controller: noHpController,
              enabled: enabled,
              label: 'No HP',
              keyboardType: TextInputType.phone,
            ),
            _Field(
              controller: emailController,
              enabled: enabled,
              label: 'Email',
              keyboardType: TextInputType.emailAddress,
            ),
            _Field(
              controller: alamatController,
              enabled: enabled,
              label: 'Alamat',
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.enabled,
    required this.label,
    this.keyboardType,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final bool enabled;
  final String label;
  final TextInputType? keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
