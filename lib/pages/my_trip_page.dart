import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/travel_spot.dart';

class MyTripPage extends StatelessWidget {
  const MyTripPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<TravelSpot>>(
      valueListenable: tripSpots,
      builder: (context, trips, _) => Scaffold(
        appBar: AppBar(title: const Text('我的行程')),
        body: trips.isEmpty
            ? const Center(child: Text('尚未加入行程'))
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: trips.length,
          itemBuilder: (context, index) {
            final spot = trips[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(spot.name),
                subtitle: Text(spot.type),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => tripSpots.value = trips.where((s) => s.name != spot.name).toList(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
