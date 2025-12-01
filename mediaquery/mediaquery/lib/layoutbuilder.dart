import 'package:flutter/material.dart';

class LayoutBuilderPage extends StatelessWidget {
  const LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejemplo Layout Builder'),
      ),
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Si el ancho disponible es menor a 400px (celular vertical)
            if (constraints.maxWidth < 400) {
              return Container(
                color: Colors.red,
                width: constraints.maxWidth,
                height: 100,
                child: const Center(
                  child: Text('Diseño compacto'),
                ),
              );
            } 
            // Si el ancho es mayor (celular horizontal o tablet)
            else {
              return Container(
                color: Colors.green,
                width: constraints.maxWidth, // Opcional, por defecto llena
                height: 200,
                child: const Center(
                  child: Text('Diseño amplio'),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}