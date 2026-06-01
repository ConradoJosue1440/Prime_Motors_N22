class Vehiculo {
  int? id;
  String imagen;
  String marca;
  String modelo;
  int anio;
  double precio;

  Vehiculo({
    this.id,
    required this.imagen,
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.precio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imagen': imagen,
      'marca': marca,
      'modelo': modelo,
      'anio': anio,
      'precio': precio,
    };
  }

  factory Vehiculo.fromMap(Map<String, dynamic> map) {
    return Vehiculo(
      id: map['id'],
      imagen: map['imagen'],
      marca: map['marca'],
      modelo: map['modelo'],
      anio: map['anio'],
      precio: map['precio'],
    );
  }
}