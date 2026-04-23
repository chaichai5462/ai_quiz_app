import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AnalyticsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Analytics")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('responses').snapshots(),
        builder: (_, snap) {
          if (!snap.hasData) return CircularProgressIndicator();

          return ListView(
            children: snap.data!.docs.map((doc) {
              return ListTile(
                title: Text(doc['studentName']),
                trailing: Text("${doc['score']} pts"),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}