import 'package:flutter/material.dart';

class CounterViewModel extends ChangeNotifier {

  final Map<String, int> _values = {};

  // Map<String, int> counters = {};

  // int getValue(String imageId) {
  //   return counters[imageId] ?? 0;
  // }

  // void increment(String imageId) {
  //   counters[imageId] = getValue(imageId) + 1;
  //   notifyListeners();
  // }

  // void decrement(String imageId) {
  //   final currentValue = counters[imageId] ?? 1;
  //
  //   if (currentValue > 1) {
  //     counters[imageId] = currentValue - 1;
  //     notifyListeners();
  //   }
  // }

  void remove(String id) {
    _values.remove(id);
    notifyListeners();
  }
}