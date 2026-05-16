import 'package:flutter/material.dart';
import '../data/spots_data.dart';
import '../widgets/spot_card.dart';

class ShakeRecommendPage extends StatelessWidget {
  const ShakeRecommendPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spot = spots[(DateTime.now().second) % spots.length];
    return Scaffold(
      appBar: AppBar(title: const Text('搖一搖推薦')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.phone_android, size: 80, color: Colors.green),
              const SizedBox(height: 16),
              const Text('今日推薦', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SpotCard(spot: spot),
            ],
          ),
        ),
      ),
    );
  }
}
