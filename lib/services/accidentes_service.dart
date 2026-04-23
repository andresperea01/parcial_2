import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/accidente.dart';

class AccidentesService {
  final Dio _dio = Dio();

  Future<List<Accidente>> fetchAccidentes() async {
    try {
      final url = dotenv.get('ACCIDENTES_API_URL');
      final response = await _dio.get('$url?\$limit=100000');
      
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Accidente.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar accidentes');
      }
    } catch (e) {
      rethrow;
    }
  }
}
