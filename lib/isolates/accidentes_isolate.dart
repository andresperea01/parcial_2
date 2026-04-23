import 'dart:async';
import 'package:flutter/foundation.dart';
import 'dart:developer' as developer;
import '../models/accidente.dart';

class AccidentesStats {
  final Map<String, double> claseStats;
  final Map<String, double> gravedadStats;
  final List<MapEntry<String, double>> topBarrios;
  final Map<String, double> diaStats;
  final int totalRecords;

  AccidentesStats({
    required this.claseStats,
    required this.gravedadStats,
    required this.topBarrios,
    required this.diaStats,
    required this.totalRecords,
  });
}

class AccidentesIsolate {
  static Future<AccidentesStats> processData(List<Accidente> data) async {
    final stopwatch = Stopwatch()..start();
    developer.log('[Isolate] Iniciado — ${data.length} registros recibidos');
    print('[Isolate] Iniciado — ${data.length} registros recibidos');

    // Stats calculations
    Map<String, double> claseStats = {};
    Map<String, double> gravedadStats = {};
    Map<String, int> barrioCounts = {};
    Map<String, double> diaStats = {};

    for (var accident in data) {
      // Clase
      claseStats[accident.claseDeAccidente] = (claseStats[accident.claseDeAccidente] ?? 0) + 1;
      
      // Gravedad
      gravedadStats[accident.gravedadDelAccidente] = (gravedadStats[accident.gravedadDelAccidente] ?? 0) + 1;
      
      // Barrio
      barrioCounts[accident.barrioHecho] = (barrioCounts[accident.barrioHecho] ?? 0) + 1;
      
      // Dia
      String dia = accident.dia.trim();
      diaStats[dia] = (diaStats[dia] ?? 0) + 1;
    }

    // Sort days
    const daysOrder = ['LUNES', 'MARTES', 'MIÉRCOLES', 'JUEVES', 'VIERNES', 'SÁBADO', 'DOMINGO'];
    var sortedDiaStats = Map.fromEntries(
      diaStats.entries.toList()..sort((a, b) {
        int indexA = daysOrder.indexOf(a.key.toUpperCase());
        int indexB = daysOrder.indexOf(b.key.toUpperCase());
        return indexA.compareTo(indexB);
      })
    );

    // Sort and get top 5 barrios
    var sortedBarrios = barrioCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    var top5Barrios = sortedBarrios.take(5).map((e) => MapEntry(e.key, e.value.toDouble())).toList();

    stopwatch.stop();
    developer.log('[Isolate] Completado en ${stopwatch.elapsedMilliseconds} ms');
    print('[Isolate] Completado en ${stopwatch.elapsedMilliseconds} ms');

    return AccidentesStats(
      claseStats: claseStats,
      gravedadStats: gravedadStats,
      topBarrios: top5Barrios,
      diaStats: sortedDiaStats,
      totalRecords: data.length,
    );
  }
}
