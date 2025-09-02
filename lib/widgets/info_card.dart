import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final String message;
  final String? imageUrl;

  const InfoCard({
    Key? key,
    required this.title,
    required this.value,
    required this.message,
    this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, color: Colors.blue),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
            if (imageUrl != null) ...[
              const SizedBox(height: 8),
              Image.network(
                imageUrl!,
                height: 100,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
