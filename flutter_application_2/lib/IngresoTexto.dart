import 'package:flutter/material.dart';
class IngresoTexto extends StatefulWidget{
  const IngresoTexto({super.key});

  @override
  State<IngresoTexto> createState() => IngresoTextoState();
}

  class IngresoTextoState extends State<IngresoTexto>{
    final TextEditingController _controller = TextEditingController();
    final _llaveFormulario = GlobalKey<FormState>();

    String textomostrado = '';
    String? opcionSeleccionada;
    bool usuarioActivo = false;

    final List<String> paises= [
      'Argentina',
      'España',
      'Colombia',
      'Mexico',
      'Peru',
      'Venezuela',
      'Rep Dominicana'
    ];

    void muestraTexto(){
      if(_llaveFormulario.currentState!.validate()){
      setState(() {
        textomostrado = '''${_controller.text}\nPais: $opcionSeleccionada\n
        Usuario Activo: ${usuarioActivo ? 'Activo' : 'Inactivo'}''';

      });
    }
    }

    void limpiaTexto(){
      setState(() {
        _controller.clear();
        textomostrado = '';
        opcionSeleccionada = null;
        usuarioActivo = false;
      });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro de nombre")),
      body: Padding(padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _llaveFormulario,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //====CAMPO DE TEXTO====
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Ingrese texto...',
                border: OutlineInputBorder(),
              ),
              validator:(value){
                if(value == null || value.isEmpty){
                  return'Por favor ingrese algun texto';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

           //=====DROPDOWN====
           DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Seleccione un pais',
              border: OutlineInputBorder()
            ),
            initialValue: opcionSeleccionada,
            items: paises.map((opcion){
              return DropdownMenuItem<String>(
                value: opcion,
                child: Text(opcion as String),
              );
            }).toList(),
            onChanged: (nuevoValor){
              setState((){
              opcionSeleccionada = nuevoValor;
            });
            },
            validator: (value){
              if (value == null){
                return 'Seleccione una opcion';
              }
              return null;
            },
        ),
           const SizedBox(height: 30),

//=====SWITCH====

            Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'usuario activo?',
                style: TextStyle(fontSize: 16),

              ),
              Switch(
                value: usuarioActivo,
                onChanged: (valornuevo){
                  setState((){
                    usuarioActivo = valornuevo;
                  });
                },
              ),
            ],
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: muestraTexto,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text('Mostrar'),
                ),
                ElevatedButton(onPressed: limpiaTexto,
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 243, 33, 33)),
                child: const Text('Limpiar'),
                )
              ],
            ),
            const SizedBox(height: 30,),

            Text(
            textomostrado.isEmpty? '''Mostrar: muestra texto
Limpiar: Limpia el texto colocado'''
           : 'Texto ingresado: $textomostrado',
           style: const TextStyle (fontSize: 18),
            )
          ],
        )
      )
    )
    );
  }
}