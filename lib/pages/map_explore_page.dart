import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapExplorePage extends StatefulWidget {
  const MapExplorePage({super.key});

  @override
  State<MapExplorePage> createState() => _MapExplorePageState();
}

class _MapExplorePageState extends State<MapExplorePage> {
  final MapController controller = MapController();
  String keyword = '';

  final mapPlaces = const [
    MapPlace('A', '檜意森活村', LatLng(23.4858, 120.4578), Colors.green),
    MapPlace('B', '嘉義公園', LatLng(23.4825, 120.4670), Colors.blue),
    MapPlace('C', '文化路夜市', LatLng(23.4779, 120.4493), Colors.orange),
    MapPlace('D', '嘉義市立美術館', LatLng(23.4768, 120.4407), Colors.pink),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = mapPlaces.where((p) => keyword.isEmpty || p.name.contains(keyword) || p.code.contains(keyword)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('地圖探索'), centerTitle: true),
      body: Stack(
        children: [
          FlutterMap(
            mapController: controller,
            options: const MapOptions(initialCenter: LatLng(23.4800, 120.4500), initialZoom: 13.5),
            children: [
              TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.explore_chiayi'),
              MarkerLayer(
                markers: filtered.map((p) => Marker(
                  point: p.point,
                  width: 80,
                  height: 70,
                  child: GestureDetector(
                    onTap: () => showModalBottomSheet(
                      context: context,
                      builder: (_) => ListTile(
                        leading: CircleAvatar(backgroundColor: p.color, foregroundColor: Colors.white, child: Text(p.code)),
                        title: Text(p.name),
                        subtitle: const Text('點擊放大查看位置'),
                        onTap: () {
                          Navigator.pop(context);
                          controller.move(p.point, 17);
                        },
                      ),
                    ),
                    child: Column(children: [
                      CircleAvatar(backgroundColor: p.color, foregroundColor: Colors.white, child: Text(p.code)),
                      CustomPaint(size: const Size(14, 10), painter: _TrianglePainter(p.color)),
                    ]),
                  ),
                )).toList(),
              ),
              const SimpleAttributionWidget(source: Text('© OpenStreetMap contributors')),
            ],
          ),
          Positioned(
            left: 12,
            right: 12,
            top: 12,
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: '搜尋地圖標記',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onChanged: (value) => setState(() => keyword = value),
            ),
          ),
        ],
      ),
    );
  }
}

class MapPlace {
  final String code;
  final String name;
  final LatLng point;
  final Color color;
  const MapPlace(this.code, this.name, this.point, this.color);
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  const _TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = ui.Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _TrianglePainter oldDelegate) => oldDelegate.color != color;
}
