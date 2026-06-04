import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: FormPage(),
    ),
  );
}


class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}


class _FormPageState extends State<FormPage> {
  
  final nombreController = TextEditingController();
  String nombre = '';

  
  @override
  void dispose() {
    nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FORMULARIOS EN FLUTTER')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              
              controller: nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
               
                setState(() {
                  nombre = nombreController.text;
                });
              },
              child: const Text('Mostrar'),
            ),
            const SizedBox(height: 20),
            Text('Hola $nombre'),
          ],
        ),
      ),
    );
  }
}