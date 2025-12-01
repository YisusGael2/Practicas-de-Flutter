
enum Fruit{
  apple, banana
}

main(){
var a=Fruit.apple;
switch(a){
case  Fruit.apple: print("es una manzana");
break;
case  Fruit.banana: print("es un plátano");
break;

}
for(Fruit value in Fruit.values){
  print(value);

}

print(Fruit.values[1]);

}


