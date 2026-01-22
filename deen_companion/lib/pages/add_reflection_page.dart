import 'package:flutter/material.dart';
import '../services/notes_service.dart';

class AddReflectionPage extends StatefulWidget {
  const AddReflectionPage({super.key});

  @override
  State<AddReflectionPage> createState() => _AddReflectionPageState();
}

class _AddReflectionPageState extends State<AddReflectionPage> {
  final TextEditingController _controller = TextEditingController();
  bool isSaving = false;

  Future<void> saveReflection() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() => isSaving = true);

    await NotesService.addReflection(_controller.text.trim());

    setState(() => isSaving = false);

    if (context.mounted) {
      Navigator.pop(context); // go back to notes page
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Reflection')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Write what’s on your heart today… 🌙',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isSaving ? null : saveReflection,
              child: isSaving
                  ? const CircularProgressIndicator()
                  : const Text('Save Reflection'),
            ),
          ],
        ),
      ),
    );
  }
}
