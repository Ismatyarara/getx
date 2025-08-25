import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  RxInt hitung = 0.obs;

  void increment() {
    if (hitung < 100) {
      hitung++;
    } else {
      Get.snackbar(
        "Stop",
        "Counter tidak boleh lebih dari 100",
        backgroundColor: const Color.fromARGB(255, 33, 243, 79),
        icon: const Icon(Icons.warning,
            color: Color.fromARGB(255, 225, 170, 189)),
        colorText: Colors.white,
      );
    }
  }

  void decrement() {
    if (hitung > 1) {
      hitung--;
    } else {
      Get.snackbar(
        "Stop",
        "Counter tidak boleh kurang dari 1",
        backgroundColor: Colors.red,
        icon:
            const Icon(Icons.error, color: Color.fromARGB(255, 224, 161, 182)),
        colorText: Colors.white,
      );
    }
  }
}
