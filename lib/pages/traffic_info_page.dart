import 'package:flutter/material.dart';

class TrafficInfoPage extends StatelessWidget {
  const TrafficInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      ('公車資訊', Icons.directions_bus, '查詢市區公車與景點周邊站牌'),
      ('火車 / 高鐵', Icons.train, '嘉義火車站、高鐵嘉義站轉乘'),
      ('YouBike / 步行', Icons.pedal_bike, '短距離移動與附近站點'),
      ('計程車 / 接駁', Icons.local_taxi, '偏遠景點與接駁提醒'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('交通資訊'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(18)),
            child: const Text('嘉義交通整合', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          ...items.map((e) => Card(child: ListTile(leading: Icon(e.$2, color: Colors.green), title: Text(e.$1), subtitle: Text(e.$3)))),
        ],
      ),
    );
  }
}
