import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_counter_app/screens/home_screen.dart';

void main() {
  runApp(GetXCounterDemo());
}

class GetXCounterDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
