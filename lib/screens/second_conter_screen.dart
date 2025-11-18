import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_counter_app/controllers/counter_controller.dart';

class SecondCounterScreen extends StatelessWidget {
  SecondCounterScreen({super.key});

  final CounterController counterController = Get.find<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Screen")),
      body: Center(
        child: Obx(() {
          return Text("Count: ${counterController.count}");
        }),
      ),
    );
  }
}
