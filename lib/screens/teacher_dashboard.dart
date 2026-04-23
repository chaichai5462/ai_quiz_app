import 'package:flutter/material.dart';
import 'platform_screen.dart';
import 'quiz_list_screen.dart';
import 'live_quiz_screen.dart';
import 'analytics_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TeacherDashboard extends StatelessWidget {
  Widget card(BuildContext c, String t, IconData i, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(c, MaterialPageRoute(builder: (_) => screen));
      },
      child: Card(
        child: Container(
          width: 140,
          height: 120,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Icon(i, size: 40), Text(t)],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Teacher Dashboard"),
        actions: [
          IconButton(
              onPressed: () => FirebaseAuth.instance.signOut(),
              icon: Icon(Icons.logout))
        ],
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              card(context, "Create", Icons.add, PlatformScreen()),
              card(context, "Quizzes", Icons.list, QuizListScreen()),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              card(context, "Live", Icons.play_circle, LiveQuizScreen()),
              card(context, "Analytics", Icons.bar_chart, AnalyticsScreen()),
            ],
          )
        ],
      ),
    );
  }
}