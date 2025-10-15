import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/class_model.dart';

class ClassDetailView extends StatefulWidget {
  final ClassModel classModel;

  const ClassDetailView({super.key, required this.classModel});

  @override
  State<ClassDetailView> createState() => _ClassDetailViewState();
}

class _ClassDetailViewState extends State<ClassDetailView> {
  // Controladores para los campos de texto
  late TextEditingController _partial1Controller;
  late TextEditingController _partial2Controller;
  late TextEditingController _partial3Controller;
  late double _finalAverage;

  @override
  void initState() {
    super.initState();
    // Inicializar controladores con los valores actuales del modelo
    _partial1Controller = TextEditingController(text: widget.classModel.partial1Note.toString());
    _partial2Controller = TextEditingController(text: widget.classModel.partial2Note.toString());
    _partial3Controller = TextEditingController(text: widget.classModel.partial3Note.toString());
    
    // Calcular el promedio inicial
    _finalAverage = widget.classModel.calculateFinalAverage();
  }
  
  // Función para guardar notas y calcular promedio
  void _calculateAndSaveAverage() {
    // Intentar parsear los valores a double. Usar 0.0 si falla.
    double p1 = double.tryParse(_partial1Controller.text) ?? 0.0;
    double p2 = double.tryParse(_partial2Controller.text) ?? 0.0;
    double p3 = double.tryParse(_partial3Controller.text) ?? 0.0;

    // Actualizar el modelo
    widget.classModel.partial1Note = p1;
    widget.classModel.partial2Note = p2;
    widget.classModel.partial3Note = p3;
    
    // Recalcular y actualizar la vista
    setState(() {
      _finalAverage = widget.classModel.calculateFinalAverage();
    });

    // Devolver el modelo actualizado a la vista anterior
    Navigator.pop(context, widget.classModel);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.classModel.name,
          style: GoogleFonts.openSans(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Ingreso de Notas Parciales',
              style: GoogleFonts.oswald(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 20),
            
            // Campo para Nota Parcial 1
            _buildNoteInputField('Parcial 1', _partial1Controller),
            const SizedBox(height: 15),

            // Campo para Nota Parcial 2
            _buildNoteInputField('Parcial 2', _partial2Controller),
            const SizedBox(height: 15),

            // Campo para Nota Parcial 3
            _buildNoteInputField('Parcial 3', _partial3Controller),
            const SizedBox(height: 30),

            // Botón para Calcular y Guardar
            ElevatedButton.icon(
              onPressed: _calculateAndSaveAverage,
              icon: const Icon(Icons.save),
              label: Text(
                'Guardar y Calcular Promedio',
                style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 40),

            // --- Resultado del Promedio ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.teal, width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    'Promedio Final',
                    style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal.shade800),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    // Formatear el promedio a dos decimales
                    _finalAverage.toStringAsFixed(2),
                    style: GoogleFonts.lato(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.teal),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para crear los campos de nota
  Widget _buildNoteInputField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: const Icon(Icons.edit_note),
        labelStyle: GoogleFonts.montserrat(),
      ),
    );
  }
}