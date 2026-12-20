import 'package:flutter/material.dart';

class SizedConfig {
  static double desktop = 1200;
  static double tablat = 800.0;
  static late double width, heigth;

  static void init(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    heigth = MediaQuery.of(context).size.height;
  }
}
