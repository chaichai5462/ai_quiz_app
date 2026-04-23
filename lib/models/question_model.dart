import 'package:flutter/material.dart';

class QuestionModel {
  String type;

  TextEditingController question = TextEditingController();
  List<TextEditingController> options = [];

  TextEditingController answer = TextEditingController();
  TextEditingController imageUrl = TextEditingController();
  TextEditingController points = TextEditingController(); // ✅ ADD THIS

  QuestionModel(this.type) {
    if (type != "Short") {
      options = List.generate(4, (_) => TextEditingController());
    }
  }
}