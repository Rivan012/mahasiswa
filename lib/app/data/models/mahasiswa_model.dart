class MahasiswaModel {
  const MahasiswaModel({
    required this.id,
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.angkatan,
    required this.alamat,
    required this.noHp,
    required this.email,
  });

  final int id;
  final String nim;
  final String nama;
  final String jurusan;
  final String angkatan;
  final String alamat;
  final String noHp;
  final String email;

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      id: json['id'] as int? ?? 0,
      nim: json['nim'] as String? ?? '-',
      nama: json['nama'] as String? ?? '-',
      jurusan: json['jurusan'] as String? ?? '-',
      angkatan: json['angkatan']?.toString() ?? '-',
      alamat: json['alamat'] as String? ?? '-',
      noHp: json['no_hp'] as String? ?? '-',
      email: json['email'] as String? ?? '-',
    );
  }
}

class MahasiswaPayload {
  const MahasiswaPayload({
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.angkatan,
    required this.alamat,
    required this.noHp,
    required this.email,
  });

  final String nim;
  final String nama;
  final String jurusan;
  final String angkatan;
  final String alamat;
  final String noHp;
  final String email;

  Map<String, dynamic> toJson() {
    return {
      'nim': nim,
      'nama': nama,
      'jurusan': jurusan,
      'angkatan': angkatan,
      'alamat': alamat,
      'no_hp': noHp,
      'email': email,
    };
  }
}
