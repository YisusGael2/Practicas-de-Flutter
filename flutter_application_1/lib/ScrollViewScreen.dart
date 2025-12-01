import 'package:flutter/material.dart';

class ScrollViewScreen extends StatelessWidget {
  const ScrollViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de datos
    final List<Map<String, String>> libros = [
      {'titulo': 'Cien años de soledad', 'autor': 'Gabriel García Márquez'},
      {'titulo': 'Don Quijote de la Mancha', 'autor': 'Miguel de Cervantes'},
      {'titulo': 'El principito', 'autor': 'Antoine de Saint-Exupéry'},
      {'titulo': '1984', 'autor': 'George Orwell'},
      {'titulo': 'La sombra del viento', 'autor': 'Carlos Ruiz Zafón'},
      {'titulo': 'Rayuela', 'autor': 'Julio Cortázar'},
      {'titulo': 'Crimen y castigo', 'autor': 'Fiódor Dostoyevski'},
      {'titulo': 'Orgullo y prejuicio', 'autor': 'Jane Austen'},
      {'titulo': 'Los juegos del hambre', 'autor': 'Suzanne Collins'},
      {'titulo': 'Harry Potter y la piedra filosofal', 'autor': 'J.K. Rowling'}
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Librería El Rincón de los Libros'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
            children: [
              
              // --- PRIMERA CARD: Información Importante ---
              Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.campaign, color: Colors.deepPurple),
                          SizedBox(width: 8),
                          Text(
                            'Información Importante',
                            style: TextStyle(
                              fontSize: 18, 
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ), // Row
                      const SizedBox(height: 8),
                      const Text(
                        '''Tenemos grandes noticias!
Pronto podrás comprar todos tus libros directamente desde nuestra aplicación.
Mantente atento a nuestra próxima actualización.''',
                      ), // Text
                    ],
                  ), // Column (interno)
                ), // Padding
              ), // Card (Fin primera card)

              // --- SEGUNDA CARD: Lista de Libros (ListView) ---
              Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 16),
                child: SizedBox(
                  height: 300,
                  child: ListView.builder(
                    itemCount: libros.length,
                    itemBuilder: (context, index) {
                      final libro = libros[index];
                      return ListTile(
                        leading: const Icon(Icons.book, color: Colors.blueAccent),
                        title: Text(libro['titulo']!),
                        subtitle: Text(libro['autor']!),
                      ); // ListTile
                    },
                  ), // ListView.builder
                ), // SizedBox
              ), // Card (Fin segunda card)

              // --- TERCERA CARD: Cuadrícula de Imágenes (GridView) ---
              Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 16),
                child: SizedBox(
                  height: 250,
                  child: GridView.count(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    children: List.generate(
                      9,
                      (index) => Container(
                        color: Colors.primaries[index % Colors.primaries.length],
                        child: const Center(
                          child: Text(
                            'Imagen de libro',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ), // Text
                        ), // Center
                      ), // Container
                    ), // List.generate
                  ), // GridView.count
                ), // SizedBox
              ), // Card (Fin tercera card)

              // --- TEXTO FINAL ---
              const Text(
                'Desplázate hacia arriba o abajo para ver todo el contenido.',
                textAlign: TextAlign.center,
                style: TextStyle(fontStyle: FontStyle.italic),
              ), // Text

            ], // Children de la Columna principal
          ), // Column principal
        ), // SingleChildScrollView
    );
  }
}