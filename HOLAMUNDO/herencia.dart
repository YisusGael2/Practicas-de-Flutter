class animal{
  String? nombre, raza;
  int? tamanio;

  animal(this.nombre, this.raza, this.tamanio);

  void DameDatos( ){
    print('Nombre: $nombre, Raza: $raza, tamaño: $tamanio');
    print('$nombre está comiendo');
  }
}

class Perro extends animal{
  Perro(String nombre, String raza, int tamanio)
      : super(nombre, raza, tamanio);

  @override
  void DameDatos( ){
    print('Nombre: $nombre, Raza: $raza, tamaño: $tamanio');
    print('$nombre está comiendo');
  }
}

void main( ){
  animal objeto1 = animal('Guillermo', 'meza', 50);
  objeto1.DameDatos( );

  Perro objeto2 = Perro ('Gael', 'barrera', 60);
  objeto2.DameDatos( );

}