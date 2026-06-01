import '../database/database_helper.dart';
import '../models/vehiculo.dart';

class VehiculoService {
  Future<int> insertarVehiculo(Vehiculo vehiculo) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('vehiculos', vehiculo.toMap());
  }

  Future<List<Vehiculo>> obtenerVehiculos() async {
    final db = await DatabaseHelper.instance.database;

    final resultado = await db.query('vehiculos');

    return resultado.map((e) => Vehiculo.fromMap(e)).toList();
  }

  Future<int> actualizarVehiculo(Vehiculo vehiculo) async {
    final db = await DatabaseHelper.instance.database;

    return await db.update(
      'vehiculos',
      vehiculo.toMap(),
      where: 'id = ?',
      whereArgs: [vehiculo.id],
    );
  }

  Future<int> eliminarVehiculo(int id) async {
    final db = await DatabaseHelper.instance.database;

    return await db.delete('vehiculos', where: 'id = ?', whereArgs: [id]);
  }
}
