import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Exercice4Screen extends StatefulWidget {
  const Exercice4Screen({super.key});

  @override
  State<Exercice4Screen> createState() => _Exercice4ScreenState();
}

class _Exercice4ScreenState extends State<Exercice4Screen> {
  List posts = [];

  @override
  void initState() {
    super.initState();
    chargerPosts();
  }

  Future<void> chargerPosts() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );
    setState(() {
      posts = jsonDecode(response.body);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(posts[index]['title']),
          );
        },
      ),
    );
  }
}
