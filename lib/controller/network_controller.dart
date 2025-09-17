import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    _checkInitialConnection();
  }

  void _updateConnectionStatus(ConnectivityResult connectivityResult) {
    if (connectivityResult == ConnectivityResult.none) {
      Get.rawSnackbar(
        messageText: const Text(
          'Please connect the internet.',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        isDismissible: false,
        duration: const Duration(days: 1),
        backgroundColor: Colors.red.shade400,
        icon: const Icon(Icons.wifi_off, color: Colors.white, size: 35),
        margin: EdgeInsets.zero,
        snackStyle: SnackStyle.GROUNDED,
      );
    } else {
      if (Get.isSnackbarOpen) {
        Get.closeAllSnackbars();
      }
      Duration(seconds: 2);
      Get.rawSnackbar(
        messageText: const Text(
          'You connect the internet already.',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        isDismissible: false,
        duration: Duration(seconds: 5),
        backgroundColor: HexColor('#4CC599'),
        icon: Icon(Icons.wifi, color: Colors.white, size: 35),
        margin: EdgeInsets.zero,
        snackStyle: SnackStyle.GROUNDED,
      );
    }
  }

  Future<void> _checkInitialConnection() async {
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result);
  }
}
