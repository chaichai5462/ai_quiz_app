import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditQuizScreen extends StatelessWidget {
  final String quizId;
  EditQuizScreen(this.quizId);

  final title = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Quiz")),
      body: Column(
        children: [
          TextField(controller: title),

          ElevatedButton(
            child: Text("Update"),
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('quizzes')
                  .doc(quizId)
                  .update({'title': title.text});

              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}