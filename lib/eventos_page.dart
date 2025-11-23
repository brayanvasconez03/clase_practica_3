import 'package:flutter/material.dart';

class EventosPage extends StatefulWidget {
  @override
  _EventosPageState createState() => _EventosPageState();
}

class _EventosPageState extends State<EventosPage> {
  String mensaje = "Interactúa con la pantalla";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Eventos de Usuario",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
      ),

      // CUERPO INTERACTIVO
      body: GestureDetector(
        onTap: () {
          setState(() {
            mensaje = "Toque detectado 👆";
          });
        },

        onHorizontalDragEnd: (details) {
          setState(() {
            mensaje = "Deslizamiento horizontal ↔️";
          });
        },

        onVerticalDragEnd: (details) {
          setState(() {
            mensaje = "Deslizamiento vertical ↕️";
          });
        },

        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.blue.shade50, // Fondo suave dinámico
          child: Center(
            child: Text(
              mensaje,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
