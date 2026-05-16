import 'package:flutter/material.dart';

class AiTripPage extends StatelessWidget {
  const AiTripPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('AI 排行程')), body: const Center(child: Text('之後可串接 Gemini API 產生行程')));
  }
}

class AiVoiceGuidePage extends StatelessWidget {
  const AiVoiceGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('AI 語音導覽')), body: const Center(child: Text('之後可產生景點導覽文字與語音')));
  }
}

class AiSpotRecognitionPage extends StatelessWidget {
  const AiSpotRecognitionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('AI 景點辨識')), body: const Center(child: Text('之後可串接相機與圖片辨識')));
  }
}
