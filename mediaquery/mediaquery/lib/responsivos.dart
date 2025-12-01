import 'package:flutter/material.dart';

class Responsivos extends StatelessWidget {
  const Responsivos({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Quita la etiqueta "Debug"
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Ejemplo Widget Expanded'),
        ),
        body: Row(
          children: [
            // PRIMER EXPANDED (Naranja)
            Expanded(
              child: Container(
                color: Colors.orange,
                height: 100,
                child: const Center(
                  child: Text(
                    'Home',
                    style: TextStyle(
                      fontFamily: 'Verdana',
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            
            // SEGUNDO EXPANDED (Verde - El doble de grande)
            Expanded(
              flex: 2, // ¡Esto hace que ocupe el doble de espacio!
              child: Container(
                color: Colors.green,
                height: 100,
                child: const Center(
                  child: Text(
                    'Menú Principal',
                    style: TextStyle(
                      fontFamily: 'Verdana',
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // TERCER EXPANDED (Azul)
            Expanded(
              child: Container(
                color: Colors.blue,
                height: 100,
                child: const Center(
                  child: Text(
                    'Contacto',
                    style: TextStyle(
                      fontFamily: 'Verdana',
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}