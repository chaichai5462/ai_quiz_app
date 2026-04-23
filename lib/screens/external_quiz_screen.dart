import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';

class ExternalQuizScreen extends StatefulWidget {
  final String type;
  ExternalQuizScreen(this.type);

  @override
  _ExternalQuizScreenState createState() => _ExternalQuizScreenState();
}

class _ExternalQuizScreenState extends State<ExternalQuizScreen> {
  final title = TextEditingController();
  final link = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.type)),
      body: Column(
        children: [
          TextField(controller: title),
          TextField(controller: link),

          ElevatedButton(
            child: Text("Paste Link"),
            onPressed: () async {
              var d = await Clipboard.getData('text/plain');
              link.text = d!.text!;
            },
          ),

          ElevatedButton(
            child: Text("Save"),
            onPressed: () async {
              await FirebaseFirestore.instance.collection('quizzes').add({
                'title': title.text,
                'platform': widget.type,
                'link': link.text,
                'status': 'pending'
              });
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}