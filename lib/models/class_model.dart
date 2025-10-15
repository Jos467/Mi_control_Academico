class ClassModel {
  String name;
  double partial1Note;
  double partial2Note;
  double partial3Note;

  ClassModel({
    required this.name,
    this.partial1Note = 0.0,
    this.partial2Note = 0.0,
    this.partial3Note = 0.0,
  });

  // Método para calcular el promedio final
  double calculateFinalAverage() {
    return (partial1Note + partial2Note + partial3Note) / 3;
  }
}