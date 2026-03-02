import 'package:flutter/material.dart';
import 'mispantallas/Inicio.dart';
import 'mispantallas/pantalla2.dart';
import 'mispantallas/pantalla3.dart';

void main() {
  runApp(MaterialApp(
    title: 'UI_Exa1_1777', // Tu número de control aquí
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/': (context) => Inicio(),
      '/perfil': (context) => Pantalla2(),
      '/catalogo': (context) => Pantalla3(),
    },
  ));
}