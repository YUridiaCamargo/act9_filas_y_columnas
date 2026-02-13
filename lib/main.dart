import 'package:flutter/material.dart';

void main() {
  runApp(const AppPasteleria());
}

class AppPasteleria extends StatelessWidget {
  const AppPasteleria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RedVelvetScreen(),
    );
  }
}

class RedVelvetScreen extends StatelessWidget {
  const RedVelvetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Rojo quemado para el AppBar
    const Color rojoQuemado = Color(0xFF8B0000);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Red velvet cake",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: rojoQuemado,
        actions: const [
          Icon(Icons.cake, color: Colors.white),
          SizedBox(width: 12),
          Icon(Icons.star, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      // Nota: Área Segura para evitar cortes en pantalla
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // FILA 1: Clásicos
              Expanded(
                child: Row(
                  children: [
                    _crearTarjetaPostre(
                      "Pastel de\nZanahoria",
                      const Color(0xFFF5F5DC),
                      Icons.cake,
                    ),
                    const SizedBox(width: 16),
                    _crearTarjetaPostre(
                      "Galleta de\nJengibre",
                      const Color(0xFFD2B48C),
                      Icons.cookie,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // FILA 2: Especialidades
              Expanded(
                child: Row(
                  children: [
                    _crearTarjetaPostre(
                      "Macaron de\nFrambuesa",
                      const Color(0xFFFFD1DC),
                      Icons.bubble_chart,
                    ),
                    const SizedBox(width: 16),
                    _crearTarjetaPostre(
                      "Donas de\nArándanos",
                      const Color(0xFFADD8E6),
                      Icons.donut_large,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // FILA 3: Gourmet
              Expanded(
                child: Row(
                  children: [
                    _crearTarjetaPostre(
                      "Pastel de\nTé Verde",
                      const Color(0xFF90EE90),
                      Icons.local_florist,
                    ),
                    const SizedBox(width: 16),
                    _crearTarjetaPostre(
                      "Galleta de\nRed Velvet",
                      const Color(0xFFFA8072),
                      Icons.cookie,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // SuperNota: Container redondeado con icono y texto negro temático
  Widget _crearTarjetaPostre(String titulo, Color colorFondo, IconData icono) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(25), // Redondeado
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 40, color: Colors.black54), // Icono temático
            const SizedBox(height: 8),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black, // Texto negro
                fontWeight: FontWeight.bold,
                fontSize: 18,
                fontFamily: 'serif', // Un toque más clásico para pastelería
              ),
            ),
          ],
        ),
      ),
    );
  }
}