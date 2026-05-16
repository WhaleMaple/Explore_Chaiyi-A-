import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/spots_data.dart';

class StampChallengePage extends StatelessWidget {
  const StampChallengePage({super.key});

  @override
  Widget build(BuildContext context) {
    final stampTargets = spots.map((e) => e.name).toList();
    return ValueListenableBuilder<Set<String>>(
      valueListenable: stampedPlaces,
      builder: (context, stamped, _) => Scaffold(
        appBar: AppBar(title: const Text('集章挑戰')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(18)),
              child: Text('已完成 ${stamped.length}/${stampTargets.length} 個章', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: stampTargets.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12),
              itemBuilder: (context, index) {
                final name = stampTargets[index];
                final done = stamped.contains(name);
                return InkWell(
                  onTap: () {
                    final next = {...stamped};
                    done ? next.remove(name) : next.add(name);
                    stampedPlaces.value = next;
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: done ? Colors.green.shade100 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: done ? Colors.green : Colors.grey.shade400, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(done ? Icons.verified : Icons.radio_button_unchecked, size: 46, color: done ? Colors.green : Colors.grey),
                        const SizedBox(height: 8),
                        Text(name, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(done ? '已蓋章' : '未完成'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
