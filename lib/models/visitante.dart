enum EstadoVisitante {
  aceptado,
  pendiente,
  finalizado,
}

class Visitante {
  final String nombre;
  final String dni;
  final String motivo;
  final DateTime fechaVisita;
  EstadoVisitante estado;

  Visitante({
    required this.nombre,
    required this.dni,
    required this.motivo,
    required this.fechaVisita,
    required this.estado,
  });
}