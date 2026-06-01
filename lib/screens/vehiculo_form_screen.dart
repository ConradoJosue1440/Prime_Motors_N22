import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/vehiculo.dart';
import '../services/vehiculo_service.dart';
import '../utils/notificaciones.dart';

class VehiculoFormScreen extends StatefulWidget {
  final Vehiculo? vehiculo;

  const VehiculoFormScreen({super.key, this.vehiculo});

  @override
  State<VehiculoFormScreen> createState() => _VehiculoFormScreenState();
}

class _VehiculoFormScreenState extends State<VehiculoFormScreen> {
  final marcaController = TextEditingController();
  final modeloController = TextEditingController();
  final anioController = TextEditingController();
  final precioController = TextEditingController();

  String? rutaImagen;

  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    if (widget.vehiculo != null) {
      marcaController.text = widget.vehiculo!.marca;
      modeloController.text = widget.vehiculo!.modelo;
      anioController.text = widget.vehiculo!.anio.toString();
      precioController.text = widget.vehiculo!.precio.toString();

      rutaImagen = widget.vehiculo!.imagen;
    }
  }

  @override
  void dispose() {
    marcaController.dispose();
    modeloController.dispose();
    anioController.dispose();
    precioController.dispose();
    super.dispose();
  }

  Future<void> seleccionarImagen() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        rutaImagen = image.path;
      });
    }
  }

  Future<void> guardarVehiculo() async {
    final vehiculo = Vehiculo(
      id: widget.vehiculo?.id,
      imagen: rutaImagen ?? '',
      marca: marcaController.text,
      modelo: modeloController.text,
      anio: int.parse(anioController.text),
      precio: double.parse(precioController.text),
    );

    if (widget.vehiculo == null) {
      await VehiculoService().insertarVehiculo(vehiculo);

    Notificaciones.exito(context, "Vehículo guardado exitosamente");

    } else {
      await VehiculoService().actualizarVehiculo(vehiculo);

      Notificaciones.exito(context, "Vehículo actualizado exitosamente");
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.vehiculo == null ? "Nuevo Vehículo" : "Editar Vehículo",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: seleccionarImagen,
              child: CircleAvatar(
                radius: 45,
                backgroundImage: rutaImagen != null
                    ? FileImage(File(rutaImagen!))
                    : null,
                child: rutaImagen == null ? const Icon(Icons.image) : null,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: marcaController,
              decoration: const InputDecoration(labelText: 'Marca'),
            ),

            TextField(
              controller: modeloController,
              decoration: const InputDecoration(labelText: 'Modelo'),
            ),

            TextField(
              controller: anioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Año'),
            ),

            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Precio'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: guardarVehiculo,
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
