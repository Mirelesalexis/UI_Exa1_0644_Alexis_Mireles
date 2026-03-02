import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil de Negocio"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      backgroundColor: Colors.blueGrey[50],
      body: SingleChildScrollView( // <--- SOLUCIÓN AL OVERFLOW
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: CircleAvatar(
                radius: 65,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: Image.network(
                    'https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/main/andale.png',
                    fit: BoxFit.cover, width: 130, height: 130,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "LÍDERES EN SOLUCIONES TECNOLÓGICAS\n\nEn Neuraloop, transformamos el futuro a través de la innovación constante y el diseño de vanguardia. Nos dedicamos apasionadamente a ofrecer dispositivos de última generación, desde procesadores de alto rendimiento hasta interfaces de realidad aumentada, garantizando siempre soporte técnico especializado para entusiastas de la tecnología y empresas que buscan dar el siguiente paso digital.\n\nNuestro compromiso fundamental es asegurar que cada usuario encuentre la herramienta perfecta para potenciar su productividad y creatividad, combinando una estética excepcional con el rendimiento más exigente del mercado actual. ¡Explora nuestro catálogo exclusivo y lleva tu experiencia tecnológica al siguiente nivel con nosotros!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/catalogo'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
              child: const Text("VER CATÁLOGO"),
            ),
            const SizedBox(height: 50),
            // Logo inferior fiel al diseño 30
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                children: [
                  Image.network('https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/refs/heads/main/Gemini_Generated_Image_6c7pmk6c7pmk6c7p.png', height: 40),
                  const Text("NEURALOOP", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}