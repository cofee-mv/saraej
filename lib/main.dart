import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, 
    home: Nombre ());//Puntos()
  }
}

class Puntos extends StatefulWidget {
  const Puntos({super.key});

  @override
  State<Puntos> createState() => _PuntosState();
}

class _PuntosState extends State<Puntos> {
  int puntos = 0;

  void aumentar() {
    setState(() {
      puntos++;
    });
  }

  void decrementar() {
    setState(() {
      puntos--;
    });
  }

  void reiniciar() {
    setState(() {
      puntos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador de puntos')),
      body: Center(
        child: Column(
          children: [
            Text(
              '$puntos',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: decrementar, child: const Text('-')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: aumentar, child: const Text('+')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: reiniciar, child: const Text('X')),
                SizedBox(width: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Mensaje extends StatefulWidget {
  const Mensaje({super.key});

  @override
  State<Mensaje> createState() => _MensajeState();
}

class _MensajeState extends State<Mensaje> {
  String mensaje = 'Sigue practicando';

  void cambiarMensaje() {
    setState(() {
      mensaje = 'Vas muy bienn';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mensaje')),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              mensaje,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: cambiarMensaje,
              child: const Text('Cambiar mensaje'),
            ),
          ],
        ),
      ),
    );
  }
}

//St
class Tarjeta extends StatefulWidget {
  const Tarjeta({super.key});

  @override
  State<Tarjeta> createState() => _TarjetaState();
}

class _TarjetaState extends State<Tarjeta> {
  Color ColorTarjeta = Colors.blue;
  String nombreColor = 'Azul';

  void cambiarRojo() {
    setState(() {
      ColorTarjeta = Colors.red;
      nombreColor = 'Rojo';
    });
  }

  void cambiarVerde() {
    setState(() {
      ColorTarjeta = Colors.green;
      nombreColor = 'Verde';
    });
  }

  void cambiarAmarillo() {
    setState(() {
      ColorTarjeta = Colors.amber;
      nombreColor = 'Amarillo';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color tarjeta'), backgroundColor: const Color.fromARGB(255, 93, 23, 255)),
      body: Center(

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: ColorTarjeta,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            SizedBox(height: 20),
            Text(
              nombreColor,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            SizedBox(height: 20,),
              ElevatedButton(
                onPressed: cambiarAmarillo,
                child: const Text('Amarillo'),
              ),    SizedBox(height: 8,),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: cambiarRojo,
                child: const Text('Rojo'),
              ),    SizedBox(height: 8,),
              ElevatedButton(
                onPressed: cambiarVerde,
                child: const Text('Verde'),
              ),    SizedBox(height: 8,),

              

          ],          
        ),
      ),
    );
  }
}

class MostrarOcultar extends StatefulWidget {
  const MostrarOcultar({super.key});

  @override
  State<MostrarOcultar> createState() => _MostrarOcultarState();
}

class _MostrarOcultarState extends State<MostrarOcultar> {
  String mensaje = "mostrar texto";

  bool mostrartexto = false;
  void CambiarTexto(){
    setState(() {
      
      if (mensaje == "mostrar texto") {
        mostrartexto = true;
        mensaje = "ocultar texto";
      } else {
        mostrartexto = false;
        mensaje = "mostrar texto";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title:  Text("Mostrar u ocultar")
    
      ),
      body: Center(
    
        child: Column(
          mainAxisSize : MainAxisSize.min,
          children: [
            Icon(Icons.apple, size: 100, color: const Color.fromARGB(255, 212, 79, 124)),   
            SizedBox(
              height: 20,
            ),
            SizedBox(height: 20,),
            if (mostrartexto)
            Text('Flutter es un kit de desarrollo de software (SDK) de código abierto creado por Google', style: TextStyle(color: Colors.purple, fontSize: 24, fontWeight: FontWeight.bold),),
              
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: CambiarTexto,
              child: Text('$mensaje'),
            ),
          ],
        ),
    )

    );  

  }
}


class Nombre extends StatefulWidget {
  const Nombre({super.key});

  @override
  State<Nombre> createState() => _NombreState();
}

class _NombreState extends State<Nombre> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController programaController = TextEditingController();
  final TextEditingController ciudadController = TextEditingController();

  String saludo = 'Escribe tu nombre';
  String programa = 'Escribe tu programa de formación';
  String ciudad = 'Escribe tu ciudad';


  void mostrarSaludo() {
    setState(() {
      saludo = 'Hola, ${nombreController.text}';
      programa = 'Programa de formación: ${programaController.text}';
      ciudad = 'Ciudad: ${ciudadController.text}';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formulario'),
        backgroundColor: Colors.pink,
      ),
      body: Column(
        children: [
          TextField(
            controller: nombreController,
            decoration: InputDecoration(
              labelText: 'Nombre',
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(),

          

              

      ),
            ),
          
            SizedBox(height: 20,),
            TextField(
              controller: programaController,
              decoration: InputDecoration(
                labelText: 'Programa de formación',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
              
              
      ),
            SizedBox(height: 20,),
            TextField(
              controller: ciudadController,
              decoration: InputDecoration(
                labelText: 'Ciudad',
                prefixIcon: Icon(Icons.location_city),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: mostrarSaludo,
              child: Text('Mostrar informacion')),
              SizedBox(height: 20,),
            Text(saludo, style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),),
            Text(programa, style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),),
            Text(ciudad, style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),),
            ],
            ),
          
        );
    
    
  }
}


