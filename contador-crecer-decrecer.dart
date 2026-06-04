import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Contador(),
    ),
  );
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador Crecer y Decrecer'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          '$contador',
          style: const TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // BOTÓN DECRECER
          FloatingActionButton(
            heroTag: 'decrecer',
            onPressed: () {
              setState(() {
                contador--;
              });
            },
            child: const Icon(Icons.remove),
          ),
          
          const SizedBox(width: 15),

          // BOTÓN CRECER
          FloatingActionButton(
            heroTag: 'crecer',
            onPressed: () {
              setState(() {
                contador++;
              });
            },
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}