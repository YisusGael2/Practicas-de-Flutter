import 'package:flutter/material.dart';

class Segundapantalla extends StatefulWidget {
  const Segundapantalla({super.key});

  @override
  State<Segundapantalla> createState() => _SegundapantallaState();
}

class _SegundapantallaState extends State<Segundapantalla> {

  int cantidadClicks = 0;

  void incrementar(){
    setState(() {
         cantidadClicks++; 
    });
  }

    void decrementar(){
    setState(() {
         cantidadClicks--; 
    });
  }

      void reiniciar(){
    setState(() {
         cantidadClicks=0; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mi primera pantalla'),
      leading: IconButton(
        onPressed: reiniciar,
        icon: Icon(Icons.refresh_rounded),),     
      ),  
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$cantidadClicks', 
          style: const TextStyle(fontSize:100, fontFamily: 'Verdana', fontWeight: FontWeight.w100)),
          const Text('Cantidad de clicks', style: TextStyle(fontSize:30, fontFamily: 'Verdana')),
          const Text('''Jesús Gael Barrera Zagal y Guillermo Mezaa Bautista''',style: TextStyle(fontSize:20, fontFamily: 'Verdana')),
        ],
      ),
      ),     
  floatingActionButton: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      FloatingActionButton(
        onPressed:incrementar,
       child: const Icon(Icons.plus_one),
      ),
      const SizedBox(width: 10,),
      FloatingActionButton(
        onPressed:decrementar,
       child: const Icon(Icons.exposure_minus_1),
      ),
    ],
  ),
      );
}
}