
import 'package:flutter/material.dart';
import '../services/notes_service.dart';
import 'add_reflection_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  late Future<List<Map<String, dynamic>>> reflectionsFuture;

  @override
  void initState() {
    super.initState();
    reflectionsFuture = NotesService.getReflections();
  }

  void refresh() {
    setState(() {
      reflectionsFuture = NotesService.getReflections();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reflections'),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddReflectionPage(),
            ),
          );
          refresh();
        },
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: reflectionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No reflections yet 🌸'),
            );
          }

          final reflections = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: reflections.length,
            itemBuilder: (context, index) {
              final item = reflections[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    item['content'],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
