import 'package:flutter/material.dart';
import 'news_detail_page.dart';

class HomePage extends StatelessWidget {
  final void Function(int index) onNavigate;
  const HomePage({super.key, required this.onNavigate});

  void _openNews(
      BuildContext context, {
        required String title,
        required String subtitle,
        required String detail,
        String? imageUrl,
      }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NewsDetailPage(
          title: title,
          subtitle: subtitle,
          detail: detail,
          imageUrl: imageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const bannerImage = 'https://picsum.photos/800/420?chiayi';

    return Scaffold(
      appBar: AppBar(title: const Text('探索嘉義之旅'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => _openNews(
              context,
              title: '嘉義週末小旅行',
              subtitle: '推薦你用半天到一天的時間探索嘉義市區。',
              detail: '可以從檜意森活村開始拍照散步，接著到嘉義公園休息，晚上安排文化路夜市或火雞肉飯作為收尾。這張活動圖之後也可以替換成你們專題自己的宣傳圖片。',
              imageUrl: bannerImage,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Image.network(bannerImage, height: 190, width: double.infinity, fit: BoxFit.cover),
                  Container(
                    height: 190,
                    alignment: Alignment.bottomLeft,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.black.withOpacity(0.25)),
                    child: const Text(
                      '嘉義週末小旅行',
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('快速入口', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _HomeShortcut(icon: Icons.place, label: '找景點', onTap: () => onNavigate(1)),
              _HomeShortcut(icon: Icons.restaurant, label: '找美食', onTap: () => onNavigate(2)),
              _HomeShortcut(icon: Icons.map, label: '看地圖', onTap: () => onNavigate(3)),
              _HomeShortcut(icon: Icons.directions_bus, label: '交通', onTap: () => onNavigate(4)),
              _HomeShortcut(icon: Icons.person, label: '我的行程', onTap: () => onNavigate(5)),
            ],
          ),
          const SizedBox(height: 20),
          const Text('最新消息', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          NewsCard(
            title: '推薦行程：文化散步半日遊',
            subtitle: '檜意森活村 → 嘉義公園 → 文化路夜市',
            onTap: () => _openNews(
              context,
              title: '推薦行程：文化散步半日遊',
              subtitle: '檜意森活村 → 嘉義公園 → 文化路夜市',
              detail: '這個行程適合第一次來嘉義的使用者。白天可以安排檜意森活村與嘉義公園，晚上再到文化路夜市吃美食。後續可和 AI 排行程功能結合，依照使用者時間自動調整順序。',
            ),
          ),
          NewsCard(
            title: '活動情報：嘉義城市探索季',
            subtitle: '完成集章任務可解鎖旅遊成就。',
            onTap: () => _openNews(
              context,
              title: '活動情報：嘉義城市探索季',
              subtitle: '完成集章任務可解鎖旅遊成就。',
              detail: '使用者到達指定景點後，可以在集章挑戰中蓋章集點。集滿指定數量後，可顯示完成挑戰或解鎖成就，讓旅遊過程更有互動感。',
            ),
          ),
          NewsCard(
            title: '美食推薦：火雞肉飯特輯',
            subtitle: '收藏想吃的店家，加入你的行程表。',
            onTap: () => _openNews(
              context,
              title: '美食推薦：火雞肉飯特輯',
              subtitle: '收藏想吃的店家，加入你的行程表。',
              detail: '這裡可以放嘉義火雞肉飯、美食店家或夜市推薦。使用者可在美食頁收藏想吃的店家，也可以加入行程，並同步到個人資訊頁的我的行程。',
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeShortcut extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _HomeShortcut({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 82,
      child: FilledButton.tonal(
        onPressed: onTap,
        style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        child: Column(children: [Icon(icon), const SizedBox(height: 4), Text(label, style: const TextStyle(fontSize: 12))]),
      ),
    );
  }
}

class NewsCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const NewsCard({super.key, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.campaign, color: Colors.green),
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
