import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LiveQuizScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live Control")),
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
                      icon: Icon(Icons.play_arrow),
                      onPressed: () => q.reference.update({'status': 'live'}),
                    ),
                    IconButton(
                      icon: Icon(Icons.stop),
                      onPressed: () => q.reference.update({'status': 'ended'}),
                    ),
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