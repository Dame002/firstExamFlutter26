import 'package:flutter/material.dart';

class Exercice2Screen extends StatelessWidget {
  const Exercice2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Application Flutter'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          const Text('Bienvenue'),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bonjour Flutter')),
              );
            },
            child: const Text('Cliquer'),
          ),
        ],
      ),
    );
  }
}
