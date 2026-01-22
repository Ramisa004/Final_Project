import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Page"),
        backgroundColor: const Color.fromARGB(255, 70, 120, 150),
        foregroundColor: Colors.tealAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome to Contact Page!",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Go Back"),
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(120, 35),
                elevation: 10,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: 250,
              height: 120,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade200,
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Contact Info:\nEmail: myemail@mail.com\nPhone: 0123456789",
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
