import 'package:flutter/material.dart';
import '../services/url_launcher_service.dart';
import 'manual_quiz_screen.dart';
import 'external_quiz_screen.dart';

class PlatformScreen extends StatelessWidget {
  Widget card(BuildContext c, String t, String type) {
    return GestureDetector(
      onTap: () async {
        if (type != "manual") await openPlatform(type);

        Navigator.push(
          c,
          MaterialPageRoute(
            builder: (_) =>
            type == "manual" ? CreateQuizScreen() : ExternalQuizScreen(type),
          ),
        );
      },
      child: Card(child: Center(child: Text(t))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Platforms")),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          card(context, "Manual", "manual"),
          card(context, "Google", "google_form"),
          card(context, "Kahoot", "kahoot"),
          card(context, "Quizizz", "quizizz"),
        ],
      ),
    );
  }
}