import 'dart:io';

void main(List<String> arguments) {
  List<Map<String, dynamic>> productos = [];
  
  print("--- INGRESO DE PRODUCTOS ---");
  for (int i = 0; i < 3; i++) {
    print("\n--- Producto ${i + 1} ---");
    
    stdout.write("Ingrese el nombre del producto: ");
    String nombre = stdin.readLineSync() ?? 'Sin nombre';

    stdout.write("Ingrese la cantidad en existencia: ");
    int existencia = 0;
    try {
      existencia = int.parse(stdin.readLineSync()!);
    } catch (e) {
      print("Valor de existencia inválido.");
    }
    
    stdout.write("Ingrese el precio del producto: ");
    double precio = 0.0;
    try {
      precio = double.parse(stdin.readLineSync()!);
    } catch (e) {
      print("Valor de precio inválido.");
    }

    Map<String, dynamic> producto = {
      'nombre': nombre,
      'existencia': existencia,
      'precio': precio
    };

    productos.add(producto);
  }


  print("\n\n--- LISTA COMPLETA DE PRODUCTOS ---");
  for (int i = 0; i < productos.length; i++) {
    print("Producto ${i + 1}:");
    print("  Nombre: ${productos[i]['nombre']}");
    print("  Existencia: ${productos[i]['existencia']} unidades");
    print("  Precio: \$${productos[i]['precio']}");
    print("---------------------------------");
  }


  print("\n--- CÁLCULO DE PROMEDIO DE PRECIOS ---");
  double sumaTotalPrecios = 0.0;
  int contador = 0;
  while (contador < productos.length) {
    sumaTotalPrecios += productos[contador]['precio'];
    contador++;
  }

  double promedio = sumaTotalPrecios / productos.length;
  // .toStringAsFixed(2) para mostrar solo 2 decimales
  print("El promedio de precios de los ${productos.length} productos es: \$${promedio.toStringAsFixed(2)}");


  print("\n--- BÚSQUEDA DEL PRODUCTO MÁS CARO ---");
  if (productos.isNotEmpty) {
    Map<String, dynamic> productoMasCaro = productos[0];
    
    for (var producto in productos) {
      if (producto['precio'] > productoMasCaro['precio']) {
        productoMasCaro = producto;
      }
    }
    
    print("El producto más caro es:");
    print("  Nombre: ${productoMasCaro['nombre']}");
    print("  Precio: \$${productoMasCaro['precio']}");
  } else {
    print("No hay productos en la lista.");
  }
}