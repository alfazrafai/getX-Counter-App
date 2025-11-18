import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_counter_app/controllers/counter_controller.dart';
import 'package:getx_counter_app/screens/second_conter_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final CounterController counterController = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),

      body: Center(child: Obx(() => Text("Count: ${counterController.count}"))),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat, // ⭐ Important

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: counterController.increment,
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 20),
          FloatingActionButton(
            onPressed: counterController.decrement,
            child: const Icon(Icons.remove),
          ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15),
        child: ElevatedButton(
          onPressed: () {
            Get.to(SecondCounterScreen());
          },
          child: const Text("Next"),
        ),
      ),
    );
  }
}
