class Usuario {
  final String nombre;
  final String dni;
  final String correo;
  final String domicilio;
  final String? fotoUrl;

  Usuario({
    required this.nombre,
    required this.dni,
    required this.correo,
    required this.domicilio,
    this.fotoUrl,
  });
}