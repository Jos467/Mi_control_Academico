import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/class_model.dart';
import '../views/class_detail_vew.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // Datos del estudiante
  final String studentName = "Jose Rubio"; // Puedes cambiar esto
  final String profileImageUrl = "https://staticg.sportskeeda.com/editor/2023/06/f157e-16862215619052-1920.jpg"; // URL de ejemplo para la foto

  // Lista de clases usando el modelo
  final List<ClassModel> classes = [
    ClassModel(name: 'Inglés'),
    ClassModel(name: 'Desarrollo Web'),
    ClassModel(name: 'Seminario de Hardware'),
    ClassModel(name: 'Gestión de Tecnología'),
    ClassModel(name: 'Programación Móvil II'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mi Control Académico',
          style: GoogleFonts.openSans(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // --- Sección de Perfil ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(profileImageUrl),
                ),
                const SizedBox(width: 20),
                Text(
                  studentName,
                  style: GoogleFonts.lato(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          
          // --- Separador ---
          const Divider(height: 1, thickness: 1),

          // --- Listado de Clases ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Text(
              'Mis Clases:',
              style: GoogleFonts.oswald(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: classes.length,
              itemBuilder: (context, index) {
                final classItem = classes[index];
                return ListTile(
                  leading: const Icon(Icons.class_, color: Colors.teal),
                  title: Text(
                    classItem.name,
                    style: GoogleFonts.montserrat(),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () async {
                    // Navegar a la pantalla de detalle y esperar el resultado (notas actualizadas)
                    final updatedClass = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ClassDetailView(classModel: classItem),
                      ),
                    );
                    
                    // Si se devuelve un ClassModel actualizado, refrescar la lista
                    if (updatedClass is ClassModel) {
                       setState(() {
                         classes[index] = updatedClass;
                       });
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}