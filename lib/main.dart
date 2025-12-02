import 'package:flutter/material.dart';
import 'api_get.dart';
import 'api_post.dart';
import 'api_currency.dart';

void main() {
  runApp(const Lecture7App());
}

class Lecture7App extends StatelessWidget {
  const Lecture7App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lecture 7 — APIs & Networking',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lecture 7 — APIs & Networking')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ApiGetPage()),
              ),
              child: const Text('Part A & B — GET Posts'),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ApiPostPage()),
              ),
              child: const Text('Part D — POST Request'),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ApiCurrencyPage()),
              ),
              child: const Text('Part E — CBU Currency Rates'),
            ),

            const SizedBox(height: 20),
            const Text(
              "Important:\n"
                  "• Add http package to pubspec.yaml\n"
                  "    http: ^0.13.6\n",
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
