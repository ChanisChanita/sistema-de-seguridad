import 'package:flutter/material.dart';
import '../models/acceso.dart';
import 'escanear_screen.dart';
import 'visitantes_screen.dart';

class AccesosScreen extends StatefulWidget {
  AccesosScreen({super.key});

  @override
  State<AccesosScreen> createState() => _AccesosScreenState();
}

class _AccesosScreenState extends State<AccesosScreen> {
  // Lista de ejemplo de accesos
  final List<Acceso> accesos = [
    Acceso(
      nombre: 'María González',
      fotoUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&h=400&fit=crop',
      fechaHora: DateTime(2025, 10, 19, 8, 45),
      lugarEntrada: 'Entrada Principal',
      permitido: true,
    ),
    Acceso(
      nombre: 'Carlos Ramírez',
      fotoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop',
      fechaHora: DateTime(2025, 10, 19, 8, 30),
      lugarEntrada: 'Entrada Principal',
      permitido: true,
    ),
    Acceso(
      nombre: 'Desconocido',
      fotoUrl: 'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=400&h=400&fit=crop',
      fechaHora: DateTime(2025, 10, 19, 7, 15),
      lugarEntrada: 'Entrada Principal',
      permitido: false,
    ),
    Acceso(
      nombre: 'Ana Martínez',
      fotoUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=400&fit=crop',
      fechaHora: DateTime(2025, 10, 18, 21, 20),
      lugarEntrada: 'Entrada Principal',
      permitido: true,
    ),
    Acceso(
      nombre: 'Pedro López',
      fotoUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop',
      fechaHora: DateTime(2025, 10, 18, 18, 45),
      lugarEntrada: 'Entrada Principal',
      permitido: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: Column(
          children: [
            Text(
              'Historial de Accesos',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Registro completo de entradas',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_outlined, color: Colors.white),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '2',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Cabecera verde (decorativa)
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),
          // Lista de accesos
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(top: 20, left: 16, right: 16, bottom: 16),
              itemCount: accesos.length,
              itemBuilder: (context, index) {
                return _buildAccesoCard(accesos[index]);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: 1, // Índice 1 = Accesos
        onTap: (index) {
          if (index == 0) {
            // Volver a Datos (Perfil)
            Navigator.pop(context);
          } else if (index == 2) {
            // Navegar a Escanear
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => EscanearScreen()),
            );
          }else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => VisitantesScreen()),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Datos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time),
            label: 'Accesos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Escanear',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Visitantes',
          ),
        ],
      ),
    );
  }

  Widget _buildAccesoCard(Acceso acceso) {
    // Formatear fecha manualmente
    final meses = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    final dia = acceso.fechaHora.day.toString().padLeft(2, '0');
    final mes = meses[acceso.fechaHora.month - 1];
    final anio = acceso.fechaHora.year;
    final hora = acceso.fechaHora.hour > 12 
        ? (acceso.fechaHora.hour - 12).toString().padLeft(2, '0')
        : acceso.fechaHora.hour.toString().padLeft(2, '0');
    final minuto = acceso.fechaHora.minute.toString().padLeft(2, '0');
    final periodo = acceso.fechaHora.hour >= 12 ? 'PM' : 'AM';
    
    final fechaFormateada = '$dia $mes $anio';
    final horaFormateada = '$hora:$minuto $periodo';

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Foto de perfil
          CircleAvatar(
            radius: 30,
            backgroundColor: acceso.fotoUrl == null ? Colors.grey[300] : null,
            backgroundImage: acceso.fotoUrl != null 
                ? NetworkImage(acceso.fotoUrl!) 
                : null,
            child: acceso.fotoUrl == null
                ? Icon(Icons.person, color: Colors.grey[600], size: 30)
                : null,
          ),
          SizedBox(width: 15),
          // Información
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  acceso.nombre,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                    SizedBox(width: 4),
                    Text(
                      '$fechaFormateada – $horaFormateada',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  acceso.lugarEntrada,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
                if (acceso.permitido) ...[
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Permitido',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}