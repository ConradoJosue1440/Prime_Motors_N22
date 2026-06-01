import 'package:flutter/material.dart';

import '../models/vehiculo.dart';
import '../services/vehiculo_service.dart';
import 'vehiculo_form_screen.dart';
import '../widgets/vehiculo_card.dart';
import 'package:intl/intl.dart';
import '../utils/notificaciones.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class Formato {
  static String moneda(double precio) {
    return NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
      decimalDigits: 2,
    ).format(precio);
  }
}

class _HomeScreenState extends State<HomeScreen> {
  final service = VehiculoService();

  List<Vehiculo> vehiculos = [];
  List<Vehiculo> vehiculosFiltrados = [];

  final TextEditingController buscarController = TextEditingController();

  @override
  void initState() {
    super.initState();
    cargarVehiculos();
  }

  Future<void> cargarVehiculos() async {
    vehiculos = await service.obtenerVehiculos();

    vehiculosFiltrados = List.from(vehiculos);
    setState(() {});
  }

  void buscarVehiculo(String texto) {
    setState(() {
      vehiculosFiltrados = vehiculos.where((vehiculo) {
        final marca = vehiculo.marca.toLowerCase();
        final modelo = vehiculo.modelo.toLowerCase();

        return marca.contains(texto.toLowerCase()) ||
            modelo.contains(texto.toLowerCase());
      }).toList();
    });
  }

  Future<void> confirmarEliminar(Vehiculo vehiculo) async {
    final eliminar = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Eliminar"),
        content: Text("¿Eliminar ${vehiculo.marca} ${vehiculo.modelo}?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text("Cancelar"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text("Eliminar"),
          ),
        ],
      ),
    );

    if (eliminar == true) {
      await service.eliminarVehiculo(vehiculo.id!);

      Notificaciones.exito(context, "Vehículo eliminado correctamente");

      cargarVehiculos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          "Prime Motors N22",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(15),
            child: TextField(
              controller: buscarController,
              onChanged: buscarVehiculo,
              decoration: InputDecoration(
                hintText: "Buscar vehículo...",
                prefixIcon: const Icon(Icons.search),

                filled: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: vehiculosFiltrados.length,
              itemBuilder: (context, index) {
                final vehiculo = vehiculosFiltrados[index];

                return VehiculoCard(
                  vehiculo: vehiculo,

                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VehiculoFormScreen(vehiculo: vehiculo),
                      ),
                    );

                    cargarVehiculos();
                  },

                  onDelete: () => confirmarEliminar(vehiculo),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const VehiculoFormScreen()),
          );

          cargarVehiculos();
        },
        icon: const Icon(Icons.add),
        label: const Text("Nuevo"),
      ),
    );
  }
}
