import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ScoreScreen extends StatelessWidget {
  final String quizId;
  ScoreScreen(this.quizId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Scores")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('responses')
            .where('quizId', isEqualTo: quizId)
            .snapshots(),
        builder: (_, snap) {
          if (!snap.hasData) return CircularProgressIndicator();

          var data = snap.data!.docs;
          data.sort((a, b) => b['score'].compareTo(a['score']));

          return ListView(
            children: data.map((e) {
              return ListTile(
                title: Text(e['studentName']),
                trailing: Text("${e['score']}"),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}