import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Exercice5Screen extends StatefulWidget {
  const Exercice5Screen({super.key});

  @override
  State<Exercice5Screen> createState() => _Exercice5ScreenState();
}

class _Exercice5ScreenState extends State<Exercice5Screen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _message = '';

  Future<void> _creerCompte() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
      setState(() => _message = 'Compte créé avec succès !');
    } catch (e) {
      setState(() => _message = 'Erreur : ${e.toString()}');
    }
  }

  Future<void> _seConnecter() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
      setState(() => _message = 'Connecté en tant que : ${_emailCtrl.text}');
    } catch (e) {
      setState(() => _message = 'Erreur : ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 5 - Firebase Auth'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Mot de passe',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _creerCompte,
              child: const Text('Créer un compte'),
            ),
            ElevatedButton(
              onPressed: _seConnecter,
              child: const Text('Se connecter'),
            ),
            const SizedBox(height: 16),
            Text(_message),
            
          ],
        ),
      ),
    );
  }
}