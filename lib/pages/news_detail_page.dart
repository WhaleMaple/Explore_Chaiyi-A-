import 'package:flutter/material.dart';

class NewsDetailPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String detail;
  final String? imageUrl;

  const NewsDetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.detail,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('消息詳情')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(imageUrl!, height: 190, width: double.infinity, fit: BoxFit.cover),
            ),
          if (imageUrl != null) const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
          const SizedBox(height: 18),
          Text(detail, style: const TextStyle(fontSize: 16, height: 1.5)),
        ],
      ),
    );
  }
}
