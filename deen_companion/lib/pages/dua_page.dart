import 'package:flutter/material.dart';
import '../data/duas.dart';

class DuasPage extends StatelessWidget {
  const DuasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Duas')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dailyDuas.length,
        itemBuilder: (context, index) {
          final dua = dailyDuas[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dua.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    dua.arabic,
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 20, height: 1.8),
                  ),
                  const SizedBox(height: 12),
                  Text(dua.translation),
                  const SizedBox(height: 8),
                  Text(
                    dua.transliteration,
                    style: const TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
