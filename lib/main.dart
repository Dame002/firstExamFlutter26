import 'package:flutter/material.dart';
import 'screens/exercice1_screen.dart';
import 'screens/exercice2_screen.dart';
import 'screens/exercice3_screen.dart';
import 'screens/exercice4_screen.dart';
import 'screens/exercice5_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Flutter',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Examen Flutter / Dart'),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Exercice 1 : Somme d\'une liste'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exercice1Screen()),
            ),
          ),
         
          ListTile(
            title: const Text('Exercice 2 : Interface Flutter'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exercice2Screen()),
            ),
          ),
          ListTile(
            title: const Text('Exercice 3 : Classe User + JSON'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exercice3Screen()),
            ),
          ),
        
          ListTile(
            title: const Text('Exercice 4 : API REST - Posts'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exercice4Screen()),
            ),
          ),
          ListTile(
            title: const Text('Exercice 5 : Firebase Auth'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exercice5Screen()),
            ),
          ),
        ],
      ),
    );
  }
}
