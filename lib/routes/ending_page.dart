import 'package:flutter/material.dart';

class EndingPage extends StatelessWidget {
  const EndingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("🌕 You Escaped!",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text(
                "The pumpkin led you out of the haunted forest.\nHappy Halloween! 🎃",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.restart_alt),
                label: const Text("Play Again"),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}