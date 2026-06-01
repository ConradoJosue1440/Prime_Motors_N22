import 'dart:io';

import 'package:flutter/material.dart';

import '../models/vehiculo.dart';
import '../screens/home_screen.dart';

class VehiculoCard extends StatelessWidget {
  final Vehiculo vehiculo;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  const VehiculoCard({
    super.key,
    required this.vehiculo,
    required this.onDelete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Imagen
              CircleAvatar(
                radius: 35,
                backgroundImage: vehiculo.imagen.isNotEmpty
                    ? FileImage(File(vehiculo.imagen))
                    : null,
                child: vehiculo.imagen.isEmpty
                    ? const Icon(Icons.directions_car, size: 30)
                    : null,
              ),

              const SizedBox(width: 15),

              // Información
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${vehiculo.marca} ${vehiculo.modelo}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(Icons.calendar_month, size: 16),

                        const SizedBox(width: 4),

                        Text(
                          "Año ${vehiculo.anio}",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        Formato.moneda(vehiculo.precio),
                        style: TextStyle(
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Botones
              Column(
                children: [
                  IconButton(
                    tooltip: 'Editar',
                    onPressed: onTap,
                    icon: const Icon(Icons.edit_outlined),
                  ),

                  IconButton(
                    tooltip: 'Eliminar',
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
