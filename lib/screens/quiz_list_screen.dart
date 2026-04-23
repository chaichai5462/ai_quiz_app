import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'edit_quiz_screen.dart';
import 'score_screen.dart';

class QuizListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Quizzes")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('quizzes').snapshots(),
        builder: (_, snap) {
          if (!snap.hasData) return Center(child: CircularProgressIndicator());

          return ListView(
            children: snap.data!.docs.map((q) {
              var d = q.data() as Map<String, dynamic>;

              String title = d['title'] ?? "No Title";
              String status = d['status'] ?? "pending";

              return ListTile(
                title: Text(title),
                subtitle: Text(status),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => EditQuizScreen(q.id)));
                        }),
                    IconButton(
                        icon: Icon(Icons.leaderboard),
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => ScoreScreen(q.id)));
                        }),
                  ],
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}