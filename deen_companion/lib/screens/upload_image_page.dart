import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../services/image_upload_service.dart';

class UploadImagePage extends StatefulWidget {
  const UploadImagePage({super.key});

  @override
  State<UploadImagePage> createState() => _UploadImagePageState();
}

class _UploadImagePageState extends State<UploadImagePage> {
  Uint8List? selectedImage;
  String? fileName;
  bool isUploading = false;

  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );

    if (result != null && result.files.single.bytes != null) {
      setState(() {
        selectedImage = result.files.single.bytes!;
        fileName = result.files.single.name;
      });
    }
  }

  Future<void> uploadImage() async {
    if (selectedImage == null || fileName == null) return;

    setState(() => isUploading = true);

    try {
      await ImageUploadService.uploadImageWeb(
        bytes: selectedImage!,
        fileName: fileName!,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image uploaded successfully')),
      );

      setState(() {
        selectedImage = null;
        fileName = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }

    setState(() => isUploading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Image')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            selectedImage != null
                ? Image.memory(selectedImage!, height: 200)
                : const Icon(Icons.image, size: 120, color: Colors.grey),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.folder_open),
              label: const Text('Choose Image'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isUploading ? null : uploadImage,
              child: isUploading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Upload to Supabase'),
            ),
          ],
        ),
      ),
    );
  }
}
