import 'package:flutter/material.dart';
import 'home_page.dart';
import 'spot_list_page.dart';
import 'map_explore_page.dart';
import 'traffic_info_page.dart';
import 'profile_page.dart';
import 'ai_assistant_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;
  Offset aiButtonPosition = const Offset(280, 560);

  void goPage(int index) => setState(() => currentIndex = index);
  Widget _drawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        goPage(index);
      },
    );
  }
  void openAiAssistant() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AiAssistantPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onNavigate: goPage),
      const SpotListPage(type: '景點'),
      const SpotListPage(type: '美食'),
      const MapExplorePage(),
      const TrafficInfoPage(),
      const ProfilePage(),
    ];

    final screenSize = MediaQuery.of(context).size;
    const buttonSize = 72.0;
    final maxX = screenSize.width - buttonSize - 12;
    final maxY = screenSize.height - buttonSize - 110;

    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.travel_explore, color: Colors.white, size: 48),
                  SizedBox(height: 12),
                  Text(
                    '探索嘉義之旅',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _drawerItem(Icons.home, '首頁', 0),
            _drawerItem(Icons.place, '景點', 1),
            _drawerItem(Icons.restaurant, '美食', 2),
            _drawerItem(Icons.map, '地圖', 3),
            _drawerItem(Icons.directions_bus, '交通資訊', 4),
            _drawerItem(Icons.person, '個人資訊', 5),
          ],
        ),
      ),
      body: Stack(
        children: [
          pages[currentIndex],
          Positioned(
            top: 48,
            left: 12,
            child: Builder(
              builder: (context) => Material(
                color: Colors.white,
                elevation: 4,
                borderRadius: BorderRadius.circular(14),
                child: IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
            ),
          ),
          Positioned(
            left: aiButtonPosition.dx.clamp(12.0, maxX),
            top: aiButtonPosition.dy.clamp(80.0, maxY),
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  aiButtonPosition = Offset(
                    (aiButtonPosition.dx + details.delta.dx).clamp(12.0, maxX),
                    (aiButtonPosition.dy + details.delta.dy).clamp(80.0, maxY),
                  );
                });
              },
              onTap: openAiAssistant,
              child: Container(
                width: buttonSize,
                height: buttonSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.smart_toy, color: Colors.white),
                    Text('AI助手', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: goPage,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: '首頁'),
          NavigationDestination(icon: Icon(Icons.place), label: '景點'),
          NavigationDestination(icon: Icon(Icons.restaurant), label: '美食'),
          NavigationDestination(icon: Icon(Icons.map), label: '地圖'),
          NavigationDestination(icon: Icon(Icons.directions_bus), label: '交通'),
          NavigationDestination(icon: Icon(Icons.person), label: '個人'),
        ],
      ),
    );
  }
}
