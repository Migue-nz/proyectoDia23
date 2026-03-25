import 'package:flutter/material.dart';
// DAM - Llanos Perez 
// TFS - Nuñez Peña 
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Carrusel de imágenes",
      theme: ThemeData(
        primarySwatch: Colors.blue
      ),
      home: const Carrusel(),
    );
  }
}

class Carrusel extends StatefulWidget {
  const Carrusel({super.key});

  @override
  State<Carrusel> createState() => _CarruselState();
}

class _CarruselState extends State<Carrusel>{
 int currentIndex = 0;

 final List<String> imagenes = List.generate(3, (index) => 'assets/${index + 1}.jpeg');

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Carrusel de imágenes",
        style: TextStyle(color: Colors.red, fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Card(
            child: Column(
              children: [
                Text(
                  "Imagen ${currentIndex + 1}",
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Image.asset(
                  imagenes[currentIndex], 
                  height: 400, 
                  width: 300,
                  fit: BoxFit.cover
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: LinearProgressIndicator(
                    value: (currentIndex + 1) / imagenes.length,
                    minHeight: 8,
                    backgroundColor: Colors.grey[300],
                    color: Colors.blue,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 145),
                  child: Row(
                   children: [
                    TextButton(
                      onPressed: retrocederCarrusel, child: const Text("Retroceder")),
                    TextButton(
                      onPressed: avanzarCarrusel, child: const Text("Avanzar")),
                   ],
                  ),
                ),
              ],
            ),
             
          ),
        ],
      ),
    );                    
  }// Función para avanzar en el carrusel
  void avanzarCarrusel() {
    setState(() {
      currentIndex = (currentIndex + 1) % imagenes.length;
    });
  }

  // Función para retroceder en el carrusel
  void retrocederCarrusel() {
    setState(() {
      currentIndex = (currentIndex - 1 + imagenes.length) % imagenes.length;
    });
  }

}


