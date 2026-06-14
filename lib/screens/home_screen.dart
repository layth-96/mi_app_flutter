import 'package:flutter/material.dart';
import '../models/item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController usuarioController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final List<Item> items = [];

  void agregarItem() {
    if (usuarioController.text.isNotEmpty &&
        passwordController.text.isNotEmpty) {
      setState(() {
        items.add(
          Item(
            usuario: usuarioController.text,
            password: passwordController.text,
          ),
        );
      });

      usuarioController.clear();
      passwordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Usuarios'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usuarioController,
              decoration: const InputDecoration(
                labelText: 'Usuario',
              ),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: agregarItem,
              child: const Text('Guardar'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(items[index].usuario),
                    subtitle: Text(items[index].password),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}