import 'dart:async';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';


///  connectivity_plus

class InternetProvider extends ChangeNotifier {

  bool isConnected = true;

  final Connectivity connectivity = Connectivity(); // wifi / data phone

  late StreamSubscription<List<ConnectivityResult>> subscription;

  InternetProvider() {
    _init();
  }

  Future<void> _init() async {

    final result = await connectivity.checkConnectivity();

    isConnected = !result.contains(ConnectivityResult.none);

    notifyListeners();

    //Listen to change internet
    subscription = connectivity.onConnectivityChanged.listen(
          (List<ConnectivityResult> result) {
            isConnected =
            !result.contains(ConnectivityResult.none);

            notifyListeners();
          },
        );
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }
}