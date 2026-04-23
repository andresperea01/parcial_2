class Accidente {
  final String claseDeAccidente;
  final String gravedadDelAccidente;
  final String barrioHecho;
  final String dia;
  final String hora;
  final String area;
  final String claseDeVehiculo;

  Accidente({
    required this.claseDeAccidente,
    required this.gravedadDelAccidente,
    required this.barrioHecho,
    required this.dia,
    required this.hora,
    required this.area,
    required this.claseDeVehiculo,
  });

  factory Accidente.fromJson(Map<String, dynamic> json) {
    return Accidente(
      claseDeAccidente: json['clase_de_accidente'] ?? 'N/A',
      gravedadDelAccidente: json['gravedad_del_accidente'] ?? 'N/A',
      barrioHecho: json['barrio_hecho'] ?? 'N/A',
      dia: json['dia'] ?? 'N/A',
      hora: json['hora'] ?? 'N/A',
      area: json['area'] ?? 'N/A',
      claseDeVehiculo: json['clase_de_vehiculo'] ?? 'N/A',
    );
  }
}
