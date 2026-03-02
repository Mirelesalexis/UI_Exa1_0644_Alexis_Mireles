import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  final List<Map<String, String>> productos = [
    {'nombre': 'Neural Node Pro', 'desc': 'Procesador cuántico de alto rendimiento.', 'precio': '\$1,200.00', 'img': 'https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/refs/heads/main/Gemini_Generated_Image_g05ypog05ypog05y.png'},
    {'nombre': 'Loop Interface', 'desc': 'Gafas de realidad aumentada con conexión neuronal.', 'precio': '\$850.00', 'img': 'https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/refs/heads/main/Gemini_Generated_Image_xkdajxxkdajxxkda.png'},
    {'nombre': 'Cyber Hub 7', 'desc': 'Estación de carga inalámbrica ultra rápida.', 'precio': '\$150.00', 'img': 'https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/refs/heads/main/Gemini_Generated_Image_qwdfitqwdfitqwdf.png'},
    {'nombre': 'Bio-Link Watch', 'desc': 'Reloj inteligente con monitoreo de ondas cerebrales.', 'precio': '\$499.00', 'img': 'https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/refs/heads/main/Gemini_Generated_Image_e7f76se7f76se7f7.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Catálogo"), backgroundColor: const Color.fromARGB(255, 70, 159, 241)),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(10),
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Text("PRODUCTOS DESTACADOS", style: TextStyle(fontWeight: FontWeight.bold))),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    title: Text(productos[index]['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${productos[index]['desc']}\n${productos[index]['precio']}"),
                    trailing: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        productos[index]['img']!,
                        width: 60, height: 60, fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) => progress == null ? child : const CircularProgressIndicator(),
                        errorBuilder: (context, error, stack) => const Icon(Icons.broken_image),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(icon: const Icon(Icons.home_outlined), onPressed: () {}),
            Row(
              children: [
                IconButton(icon: const Icon(Icons.local_mall_outlined), onPressed: () {}),
                IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
                IconButton(icon: const Icon(Icons.person_outline), onPressed: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}