import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: const Text("Alexis Raul Mireles Moreno - 6ºI"), 
        backgroundColor: const Color.fromARGB(255, 56, 64, 153),
        centerTitle: true,
        actions: const [Icon(Icons.person_add), SizedBox(width: 10)],
      ),
      body: SingleChildScrollView( // Evita el error de overflow al abrir el teclado
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            children: [
              Image.network(
                'https://raw.githubusercontent.com/Mirelesalexis/imagenes-examen/refs/heads/main/Gemini_Generated_Image_6c7pmk6c7pmk6c7p.png',
                height: 80,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              const Text("REGISTRATION", style: TextStyle(letterSpacing: 5, color: Colors.grey)),
              const SizedBox(height: 40),
              _buildTextField("Nombre Completo", Icons.person_outline),
              const SizedBox(height: 15),
              _buildTextField("Correo Electrónico", Icons.email_outlined),
              const SizedBox(height: 15),
              _buildTextField("Teléfono de Contacto", Icons.phone_android_outlined),
              const SizedBox(height: 15),
              _buildTextField("Contraseña", Icons.lock_outline, isPassword: true),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity, 
                height: 55,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/perfil'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 55, 65, 168),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("NEXT", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.indigo),
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}