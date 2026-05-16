import 'package:flutter/material.dart';
import 'ai_feature_pages.dart';

class AiAssistantPage extends StatelessWidget {
  const AiAssistantPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 助手'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          AiMenuTile(icon: Icons.auto_awesome, title: 'AI 排行程', page: AiTripPage()),
          AiMenuTile(icon: Icons.record_voice_over, title: 'AI 語音導覽', page: AiVoiceGuidePage()),
          AiMenuTile(icon: Icons.camera_alt, title: 'AI 景點辨識', page: AiSpotRecognitionPage()),
        ],
      ),
    );
  }
}

class AiMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget page;
  const AiMenuTile({super.key, required this.icon, required this.title, required this.page});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}
