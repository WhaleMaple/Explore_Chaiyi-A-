import 'package:flutter/material.dart';
import '../models/travel_spot.dart';

final ValueNotifier<List<TravelSpot>> favoriteSpots = ValueNotifier([]);
final ValueNotifier<List<TravelSpot>> tripSpots = ValueNotifier([]);
final ValueNotifier<Set<String>> stampedPlaces = ValueNotifier({'檜意森活村', '文化路夜市'});

void addSpot(ValueNotifier<List<TravelSpot>> target, TravelSpot spot) {
  if (!target.value.any((item) => item.name == spot.name)) {
    target.value = [...target.value, spot];
  }
}

void toggleSpot(ValueNotifier<List<TravelSpot>> target, TravelSpot spot) {
  if (target.value.any((item) => item.name == spot.name)) {
    target.value = target.value.where((item) => item.name != spot.name).toList();
  } else {
    target.value = [...target.value, spot];
  }
}
