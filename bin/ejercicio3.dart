import 'dart:io';
import 'package:ejercicio3/ejercicio3.dart' as ejercicio3;


class ShoppingActions{
  


  double getArea(double radio){
    double area = pi * (radio * radio);
    return area;
  }

  double getVelocity(double distance, double time){
    double velocity = distance / time;
    return velocity;
  }

  void getMenorOMayor(int age1){
    if(age1 >= 18){
      print("Es mayor de edad");
    }else{
      print("Es menor de edad");
    }
  }
}

void main(List<String> arguments) {
  var optionApp = 1;
  Mathexercises math1 = Mathexercises();

    while(optionApp != 4){
      print("Bienvenido al programa mate-gunther, por favor, ingrese la opción de su interes");
      print("1. Calcular área \n2. Calcular velocidad \n3. Ver si eres mayor de edad \n4. Salir");
      optionApp = int.parse(stdin.readLineSync()!);

      switch(optionApp){
        case 1:
          var optionContinuar = 1;

          while(optionContinuar == 1){
            print("Bienvenido al programa para calcular el área de un circulo");
            stdout.write("Por favor, ingrese el radio del circulo: ");

            try{
              double? radio = double.parse(stdin.readLineSync()!);
              double area = math1.getArea(radio);

              stdout.write("El área del circulo es: $area \n");
            }catch(e){
              print("Valor invalido");
            }

            stdout.write("¿Desea seguir calculando? (1: SI, 2: NO)");
            optionContinuar = int.parse(stdin.readLineSync()!);
          }

        case 2:
          var optionContinuar = 1;

          while(optionContinuar == 1){
            print("Bienvenido al programa para calcular la velocidad");
            stdout.write("Por favor, ingrese la distancia recorrida: ");

            try{
              
              double distance = double.parse(stdin.readLineSync()!);

              stdout.write("Por favor, ingrese el tiempo que duro: ");

              double time = double.parse(stdin.readLineSync()!);
              double velocity = math1.getVelocity(distance, time);
              stdout.write("La velocidad fue de $velocity \n");
            }catch(e){
              print("Valor invalido, intentelo de nuevo");
            }

            print("¿Desea seguir calculando? (1:SI, 2: NO): ");
            optionContinuar = int.parse(stdin.readLineSync()!);
          }

        case 3:
          var optionContinuar = 1;

          while(optionContinuar == 1){
            print("Bienvenido al programa para ver si eres mayor o menor de edad");
            stdout.write("Por favor, ingrese su edad: ");

            try{
              int age = int.parse(stdin.readLineSync()!);
              math1.getMenorOMayor(age);
            }catch(e){
              print("Valor invalido, intentelo de nuevo");
            }

            print("¿Desea seguir ingresando edades? (1:SI, 2: NO): ");
            optionContinuar = int.parse(stdin.readLineSync()!);
          }

        case 4:
          print("Gracias por usar el programa!");
          exit(0);

        default:
          print("Valor no valido, vuelva a ingresar por favor");
      }
    }
}
