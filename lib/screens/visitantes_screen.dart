import 'package:flutter/material.dart';
import '../models/visitante.dart';
import 'accesos_screen.dart';
import 'escanear_screen.dart';

class VisitantesScreen extends StatefulWidget {
  const VisitantesScreen({super.key});

  @override
  State<VisitantesScreen> createState() => _VisitantesScreenState();
}

class _VisitantesScreenState extends State<VisitantesScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _dniController = TextEditingController();
  final _motivoController = TextEditingController();
  final _fechaController = TextEditingController();
  final _horaController = TextEditingController();
  final _searchController = TextEditingController();
  
  String _filtroEstado = 'Todos los estados';
  
  // Lista de visitantes de ejemplo
  final List<Visitante> _visitantes = [
    Visitante(
      nombre: 'Carlos Ramírez',
      dni: '45678901',
      motivo: 'Entrega de paquete',
      fechaVisita: DateTime(2025, 11, 6, 14, 0),
      estado: EstadoVisitante.aceptado,
    ),
    Visitante(
      nombre: 'Ana Martínez',
      dni: '56789012',
      motivo: 'Visita familiar',
      fechaVisita: DateTime(2025, 11, 7, 10, 0),
      estado: EstadoVisitante.pendiente,
    ),
    Visitante(
      nombre: 'Pedro López',
      dni: '67890123',
      motivo: 'Reparación de electrodomésticos',
      fechaVisita: DateTime(2025, 11, 4, 9, 0),
      estado: EstadoVisitante.finalizado,
    ),
  ];

  @override
  void dispose() {
    _nombreController.dispose();
    _dniController.dispose();
    _motivoController.dispose();
    _fechaController.dispose();
    _horaController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _registrarVisitante() {
    if (_formKey.currentState!.validate()) {
      // Aquí iría la lógica para guardar el visitante
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Visitante registrado exitosamente'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      
      // Limpiar formulario
      _nombreController.clear();
      _dniController.clear();
      _motivoController.clear();
      _fechaController.clear();
      _horaController.clear();
    }
  }

  Future<void> _seleccionarFecha() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2026),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.green,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _fechaController.text = '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  Future<void> _seleccionarHora() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.green,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _horaController.text = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  List<Visitante> _filtrarVisitantes() {
    List<Visitante> filtrados = _visitantes;
    
    // Filtrar por búsqueda
    if (_searchController.text.isNotEmpty) {
      filtrados = filtrados.where((v) =>
        v.nombre.toLowerCase().contains(_searchController.text.toLowerCase()) ||
        v.dni.contains(_searchController.text)
      ).toList();
    }
    
    // Filtrar por estado
    if (_filtroEstado != 'Todos los estados') {
      EstadoVisitante estado;
      switch (_filtroEstado) {
        case 'Aceptado':
          estado = EstadoVisitante.aceptado;
          break;
        case 'Pendiente':
          estado = EstadoVisitante.pendiente;
          break;
        case 'Finalizado':
          estado = EstadoVisitante.finalizado;
          break;
        default:
          return filtrados;
      }
      filtrados = filtrados.where((v) => v.estado == estado).toList();
    }
    
    return filtrados;
  }

  @override
  Widget build(BuildContext context) {
    final visitantesFiltrados = _filtrarVisitantes();
    
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: Column(
          children: [
            Text(
              'Gestión de Visitantes',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Registro y control de visitas',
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Cabecera verde
            Container(
              padding: EdgeInsets.only(bottom: 30),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.person_add, color: Colors.green, size: 24),
                        SizedBox(width: 10),
                        Text(
                          'Registrar Visitante',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Añadir nuevo visitante al sistema',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 20),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nombre del visitante
                          Text(
                            'Nombre del visitante',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _nombreController,
                            decoration: InputDecoration(
                              hintText: 'Nombre completo',
                              prefixIcon: Icon(Icons.person_outline, color: Colors.green),
                              filled: true,
                              fillColor: Colors.grey[50],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingrese el nombre';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          
                          // DNI
                          Text(
                            'DNI',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _dniController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: 'Número de documento',
                              prefixIcon: Icon(Icons.credit_card, color: Colors.green),
                              filled: true,
                              fillColor: Colors.grey[50],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingrese el DNI';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          
                          // Motivo de visita
                          Text(
                            'Motivo de visita',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _motivoController,
                            maxLines: 2,
                            decoration: InputDecoration(
                              hintText: 'Describe el motivo de la visita',
                              prefixIcon: Icon(Icons.description_outlined, color: Colors.green),
                              filled: true,
                              fillColor: Colors.grey[50],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingrese el motivo';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          
                          // Fecha y Hora
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Fecha de visita',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    TextFormField(
                                      controller: _fechaController,
                                      readOnly: true,
                                      onTap: _seleccionarFecha,
                                      decoration: InputDecoration(
                                        hintText: 'dd/mm/aaaa',
                                        prefixIcon: Icon(Icons.calendar_today, color: Colors.green),
                                        filled: true,
                                        fillColor: Colors.grey[50],
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                          borderSide: BorderSide.none,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Seleccione fecha';
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Hora de visita',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    TextFormField(
                                      controller: _horaController,
                                      readOnly: true,
                                      onTap: _seleccionarHora,
                                      decoration: InputDecoration(
                                        hintText: '--:--',
                                        prefixIcon: Icon(Icons.access_time, color: Colors.green),
                                        filled: true,
                                        fillColor: Colors.grey[50],
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                          borderSide: BorderSide.none,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Seleccione hora';
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          
                          // Botón registrar
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton.icon(
                              onPressed: _registrarVisitante,
                              icon: Icon(Icons.check_circle_outline),
                              label: Text(
                                'Registrar visitante',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Sección de visitantes registrados
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Visitantes Registrados',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${visitantesFiltrados.length}',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  
                  // Buscador
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Buscar por nombre o DNI...',
                      prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  // Filtro por estado
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _filtroEstado,
                        isExpanded: true,
                        icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
                        items: ['Todos los estados', 'Aceptado', 'Pendiente', 'Finalizado']
                            .map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _filtroEstado = newValue!;
                          });
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  // Lista de visitantes
                  ...visitantesFiltrados.map((visitante) => _buildVisitanteCard(visitante)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => AccesosScreen()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => EscanearScreen()),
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

  Widget _buildVisitanteCard(Visitante visitante) {
    Color estadoColor;
    String estadoTexto;
    
    switch (visitante.estado) {
      case EstadoVisitante.aceptado:
        estadoColor = Colors.green;
        estadoTexto = 'Aceptado';
        break;
      case EstadoVisitante.pendiente:
        estadoColor = Colors.orange;
        estadoTexto = 'Pendiente';
        break;
      case EstadoVisitante.finalizado:
        estadoColor = Colors.grey;
        estadoTexto = 'Finalizado';
        break;
    }
    
    final iniciales = visitante.nombre.split(' ').map((n) => n[0]).take(2).join();
    
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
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
      child: Column(
        children: [
          Row(
            children: [
              // Avatar con iniciales
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.green[100],
                child: Text(
                  iniciales,
                  style: TextStyle(
                    color: Colors.green[700],
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(width: 12),
              // Información
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visitante.nombre,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'DNI: ${visitante.dni}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      visitante.motivo,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              // Badge de estado
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: estadoColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  estadoTexto,
                  style: TextStyle(
                    color: estadoColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          // Fecha y hora
          Row(
            children: [
              Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
              SizedBox(width: 5),
              Text(
                '${visitante.fechaVisita.day.toString().padLeft(2, '0')}/${visitante.fechaVisita.month.toString().padLeft(2, '0')}/${visitante.fechaVisita.year}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              SizedBox(width: 15),
              Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
              SizedBox(width: 5),
              Text(
                '${visitante.fechaVisita.hour.toString().padLeft(2, '0')}:${visitante.fechaVisita.minute.toString().padLeft(2, '0')}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ],
          ),
          
          // Botones de acción según el estado
          if (visitante.estado == EstadoVisitante.aceptado) ...[
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        visitante.estado = EstadoVisitante.finalizado;
                      });
                    },
                    icon: Icon(Icons.check, size: 18),
                    label: Text('Marcar como finalizado'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey[700],
                      side: BorderSide(color: Colors.grey[300]!),
                      padding: EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ] else if (visitante.estado == EstadoVisitante.pendiente) ...[
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        visitante.estado = EstadoVisitante.aceptado;
                      });
                    },
                    icon: Icon(Icons.check_circle, size: 18),
                    label: Text('Aceptar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Rechazar visitante'),
                          content: Text('¿Está seguro de rechazar esta visita?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Cancelar'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                setState(() {
                                  _visitantes.remove(visitante);
                                });
                              },
                              child: Text('Rechazar', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Rechazar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: BorderSide(color: Colors.red),
                      padding: EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}