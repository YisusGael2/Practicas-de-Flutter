import 'package:flutter/material.dart';

class ListaElementos extends StatelessWidget {
  const ListaElementos({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de datos (Duplicada para que sea larga y haga scroll)
    final List<String> frutas = [
      'Manzana', 'Banana', 'Naranja', 'Uva', 'Sandía',
      'Mango', 'Fresa', 'Melón', 'Guayaba', 'Piña', 'Cereza',
      // --- Elementos repetidos para probar el Scroll ---
      'Manzana', 'Banana', 'Naranja', 'Uva', 'Sandía',
      'Mango', 'Fresa', 'Melón', 'Guayaba', 'Piña', 'Cereza',
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Lista de frutas'),
          backgroundColor: Colors.teal, // Color verde azulado
        ),
        // Usamos ListView.builder para listas que pueden ser infinitas
        body: ListView.builder(
          itemCount: frutas.length, // Cantidad de elementos
          itemBuilder: (context, index) {
            return ListTile(
              // Ícono a la izquierda (Carrito)
              leading: const Icon(Icons.local_grocery_store),
              
              // Título principal
              title: Text('Fruta número ${index + 1}'),
              
              // Ícono a la derecha (Flecha tipo iOS)
              trailing: const Icon(
                Icons.arrow_forward_ios, 
                size: 16
              ),
              
              // Acción al tocar el elemento
              onTap: () {
                // Muestra un mensajito abajo (SnackBar)
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Seleccionaste: ${frutas[index]}'),
                    duration: const Duration(seconds: 1), // Opcional
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}