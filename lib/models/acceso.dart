class Acceso {
  final String nombre;
  final String? fotoUrl;
  final DateTime fechaHora;
  final String lugarEntrada;
  final bool permitido;

  Acceso({
    required this.nombre,
    this.fotoUrl,
    required this.fechaHora,
    required this.lugarEntrada,
    required this.permitido,
  });
}