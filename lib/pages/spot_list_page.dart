import 'package:flutter/material.dart';
import '../data/spots_data.dart';
import '../widgets/spot_card.dart';

class SpotListPage extends StatefulWidget {
  final String type;
  const SpotListPage({super.key, required this.type});

  @override
  State<SpotListPage> createState() => _SpotListPageState();
}

class _SpotListPageState extends State<SpotListPage> {
  String keyword = '';

  @override
  Widget build(BuildContext context) {
    final filteredSpots = spots.where((spot) {
      final key = keyword.trim();
      return spot.type == widget.type &&
          (key.isEmpty || spot.name.contains(key) || spot.description.contains(key));
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('${widget.type}推薦'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: '搜尋${widget.type}',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onChanged: (value) => setState(() => keyword = value),
          ),
          const SizedBox(height: 12),
          if (filteredSpots.isEmpty) const Center(child: Padding(padding: EdgeInsets.all(30), child: Text('找不到資料'))),
          ...filteredSpots.map((spot) => SpotCard(spot: spot)),
        ],
      ),
    );
  }
}
