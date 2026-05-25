import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../services/auth_service.dart';
import '../models/mahasiswa_model.dart';

class MahasiswaApiService {
  const MahasiswaApiService(this._authService);

  final AuthService _authService;

  String get _baseUrl {
    return 'https://api.rivan.my.id/api';
  }

  Future<List<MahasiswaModel>> getMahasiswa() async {
    final body = await _sendRequest(
      request: (headers) =>
          http.get(Uri.parse('$_baseUrl/mahasiswa'), headers: headers),
    );

    final data = body['data'];
    if (data is! List) {
      throw Exception('Format response API tidak valid.');
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(MahasiswaModel.fromJson)
        .toList();
  }

  Future<MahasiswaModel> getMahasiswaById(int id) async {
    final body = await _sendRequest(
      request: (headers) =>
          http.get(Uri.parse('$_baseUrl/mahasiswa/$id'), headers: headers),
    );

    final data = body['data'];
    if (data is! Map<String, dynamic>) {
      throw Exception('Format response detail mahasiswa tidak valid.');
    }

    return MahasiswaModel.fromJson(data);
  }

  Future<MahasiswaModel> createMahasiswa(MahasiswaPayload payload) async {
    final body = await _sendRequest(
      request: (headers) => http.post(
        Uri.parse('$_baseUrl/mahasiswa'),
        headers: headers,
        body: jsonEncode(payload.toJson()),
      ),
    );

    final data = body['data'];
    if (data is! Map<String, dynamic>) {
      throw Exception('Format response tambah mahasiswa tidak valid.');
    }

    return MahasiswaModel.fromJson(data);
  }

  Future<MahasiswaModel> updateMahasiswa({
    required int id,
    required MahasiswaPayload payload,
  }) async {
    final body = await _sendRequest(
      request: (headers) => http.put(
        Uri.parse('$_baseUrl/mahasiswa/$id'),
        headers: headers,
        body: jsonEncode(payload.toJson()),
      ),
    );

    final data = body['data'];
    if (data is! Map<String, dynamic>) {
      throw Exception('Format response update mahasiswa tidak valid.');
    }

    return MahasiswaModel.fromJson(data);
  }

  Future<void> deleteMahasiswa(int id) async {
    await _sendRequest(
      request: (headers) =>
          http.delete(Uri.parse('$_baseUrl/mahasiswa/$id'), headers: headers),
    );
  }

  Future<Map<String, dynamic>> _sendRequest({
    required Future<http.Response> Function(Map<String, String> headers)
    request,
  }) async {
    final token = await _authService.getIdToken();
    final response = await request({
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    });

    final body = _decodeBody(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(body['message'] ?? 'Request API gagal.');
    }

    return body;
  }

  Map<String, dynamic> _decodeBody(String responseBody) {
    if (responseBody.isEmpty) return <String, dynamic>{};

    final decodedBody = jsonDecode(responseBody);
    if (decodedBody is Map<String, dynamic>) return decodedBody;

    return <String, dynamic>{'message': 'Format response API tidak valid.'};
  }
}
