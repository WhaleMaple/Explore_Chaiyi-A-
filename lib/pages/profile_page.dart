import 'package:flutter/material.dart';
import 'my_trip_page.dart';
import 'favorite_page.dart';
import 'shake_recommend_page.dart';
import 'stamp_challenge_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('個人資訊'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 42)),
                      Positioned(right: 0, bottom: 0, child: CircleAvatar(radius: 13, backgroundColor: Colors.green, child: Icon(Icons.edit, color: Colors.white, size: 15))),
                    ],
                  ),
                  const SizedBox(width: 16),
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('旅人使用者', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    Text('可編輯頭像與個人資訊'),
                  ])),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          _ProfileButton(icon: Icons.event_note, title: '我的行程', page: const MyTripPage()),
          _ProfileButton(icon: Icons.shuffle, title: '搖一搖推薦', page: const ShakeRecommendPage()),
          _ProfileButton(icon: Icons.card_giftcard, title: '集章挑戰', page: const StampChallengePage()),
          _ProfileButton(icon: Icons.favorite, title: '我的收藏', page: const FavoritePage()),
        ],
      ),
    );
  }
}

class _ProfileButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget page;
  const _ProfileButton({required this.icon, required this.title, required this.page});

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
