import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/establecimiento.dart';

class EstablecimientosService {
  final Dio _dio = Dio();
  final String _baseUrl = dotenv.get('PARKING_API_URL');

  Future<List<Establecimiento>> fetchEstablecimientos() async {
    try {
      final response = await _dio.get('$_baseUrl/establecimientos');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Establecimiento.fromJson(json)).toList();
      }
      throw Exception('Error al cargar establecimientos');
    } catch (e) {
      rethrow;
    }
  }

  Future<Establecimiento> fetchEstablecimiento(int id) async {
    try {
      final response = await _dio.get('$_baseUrl/establecimientos/$id');
      if (response.statusCode == 200) {
        return Establecimiento.fromJson(response.data);
      }
      throw Exception('Error al cargar establecimiento');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> createEstablecimiento(Establecimiento establishment, XFile? logo) async {
    try {
      FormData formData = FormData.fromMap({
        ...establishment.toJson(),
        if (logo != null)
          'logo': kIsWeb 
            ? MultipartFile.fromBytes(await logo.readAsBytes(), filename: logo.name)
            : await MultipartFile.fromFile(logo.path, filename: logo.name),
      });

      await _dio.post('$_baseUrl/establecimientos', data: formData);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateEstablecimiento(int id, Establecimiento establishment, XFile? logo) async {
    try {
      FormData formData = FormData.fromMap({
        ...establishment.toJson(),
        '_method': 'PUT',
        if (logo != null)
          'logo': kIsWeb 
            ? MultipartFile.fromBytes(await logo.readAsBytes(), filename: logo.name)
            : await MultipartFile.fromFile(logo.path, filename: logo.name),
      });

      await _dio.post('$_baseUrl/establecimiento-update/$id', data: formData);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteEstablecimiento(int id) async {
    try {
      await _dio.delete('$_baseUrl/establecimientos/$id');
    } catch (e) {
      rethrow;
    }
  }
}
