import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../services/accidentes_service.dart';
import '../isolates/accidentes_isolate.dart';
import '../models/accidente.dart';

class AccidentesStatsView extends StatefulWidget {
  const AccidentesStatsView({super.key});

  @override
  State<AccidentesStatsView> createState() => _AccidentesStatsViewState();
}

class _AccidentesStatsViewState extends State<AccidentesStatsView> {
  final _service = AccidentesService();
  AccidentesStats? _stats;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final data = await _service.fetchAccidentes();
      final stats = await compute(AccidentesIsolate.processData, data);
      if (mounted) {
        setState(() {
          _stats = stats;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estadísticas Tuluá')),
      body: _error != null
          ? Center(child: Text('Error: $_error'))
          : Skeletonizer(
              enabled: _isLoading,
              child: _isLoading ? _buildSkeleton() : _buildContent(),
            ),
    );
  }

  Widget _buildSkeleton() {
    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context, index) => Card(
        margin: const EdgeInsets.all(16),
        child: Container(height: 300, width: double.infinity),
      ),
    );
  }

  Widget _buildContent() {
    if (_stats == null) return const SizedBox.shrink();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildCard('Clase de Accidente', _buildPieChart(_stats!.claseStats)),
          _buildCard('Gravedad del Accidente', _buildPieChart(_stats!.gravedadStats)),
          _buildCard('Top 5 Barrios', _buildBarChart(_stats!.topBarrios)),
          _buildCard('Distribución por Día', _buildBarChart(_stats!.diaStats.entries.toList())),
        ],
      ),
    );
  }

  Widget _buildCard(String title, Widget chart) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            SizedBox(height: 250, child: chart),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart(Map<String, double> stats) {
    final colors = [Colors.blue, Colors.red, Colors.green, Colors.orange, Colors.purple, Colors.cyan];
    int index = 0;

    return PieChart(
      PieChartData(
        sections: stats.entries.map((e) {
          final color = colors[index % colors.length];
          index++;
          return PieChartSectionData(
            value: e.value,
            title: _stats!.totalRecords > 0 
                ? '${(e.value / _stats!.totalRecords * 100).toStringAsFixed(1)}%'
                : '0%',
            color: color,
            radius: 50,
            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
            badgeWidget: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.white.withOpacity(0.8),
              child: Text(e.key, style: const TextStyle(fontSize: 10)),
            ),
            badgePositionPercentageOffset: 1.3,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBarChart(List<MapEntry<String, double>> data) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: data.isEmpty ? 10 : data.map((e) => e.value).reduce((a, b) => a > b ? a : b) * 1.2,
        barGroups: data.asMap().entries.map((e) {
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value.value,
                color: Colors.blueAccent,
                width: 16,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }).toList(),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= 0 && value.toInt() < data.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Transform.rotate(
                      angle: -0.5,
                      child: Text(
                        data[value.toInt()].key,
                        style: const TextStyle(fontSize: 8),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
      ),
    );
  }
}
