import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question_model.dart';
import 'question_preview_screen.dart';

class CreateQuizScreen extends StatefulWidget {
  @override
  _CreateQuizScreenState createState() => _CreateQuizScreenState();
}

class _CreateQuizScreenState extends State<CreateQuizScreen> {
  final title = TextEditingController();
  final time = TextEditingController();

  List<QuestionModel> questions = [];

  void addQuestion(String type) {
    setState(() {
      questions.add(QuestionModel(type));
    });
  }

  @override
  void initState() {
    super.initState();
    addQuestion("MCQ");
  }

  Widget buildQuestion(QuestionModel q, int i) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Text("Q${i + 1} (${q.type})",
                style: TextStyle(fontWeight: FontWeight.bold)),

            TextField(
              controller: q.question,
              decoration: InputDecoration(labelText: "Question"),
            ),

            TextField(
              controller: q.imageUrl,
              decoration: InputDecoration(labelText: "Image URL (optional)"),
            ),

            ...q.options.map((opt) {
              return TextField(
                controller: opt,
                decoration: InputDecoration(labelText: "Option"),
              );
            }),

            TextField(
              controller: q.answer,
              decoration: InputDecoration(labelText: "Correct Answer"),
            ),

            TextField(
              controller: q.points,
              decoration: InputDecoration(labelText: "Points"),
            ),
          ],
        ),
      ),
    );
  }

  void previewQuiz() {
    List<Map<String, dynamic>> previewQuestions = questions.map((q) {
      return {
        'question': q.question.text,
        'options': q.options.map((e) => e.text).toList(),
        'answer': q.answer.text,
        'image': q.imageUrl.text,
      };
    }).toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuestionPreviewScreen(previewQuestions),
      ),
    );
  }

  Future<void> saveQuiz() async {
    var ref = await FirebaseFirestore.instance
        .collection('quizzes')
        .add({
      'title': title.text,
      'platform': 'manual',
      'status': 'pending',
      'time': int.tryParse(time.text) ?? 60,
    });

    for (var q in questions) {
      await FirebaseFirestore.instance.collection('questions').add({
        'quizId': ref.id,
        'type': q.type,
        'question': q.question.text,
        'options': q.options.map((e) => e.text).toList(),
        'answer': q.answer.text,
        'points': int.tryParse(q.points.text) ?? 10,
        'image': q.imageUrl.text,
      });
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Advanced Quiz Builder")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),

            TextField(
              controller: title,
              decoration: InputDecoration(
                  labelText: "Quiz Title",
                  border: OutlineInputBorder()),
            ),

            SizedBox(height: 10),

            TextField(
              controller: time,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: "Time (seconds)",
                  border: OutlineInputBorder()),
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                    onPressed: () => addQuestion("MCQ"),
                    child: Text("MCQ")),
                ElevatedButton(
                    onPressed: () => addQuestion("TrueFalse"),
                    child: Text("T/F")),
                ElevatedButton(
                    onPressed: () => addQuestion("Short"),
                    child: Text("Short")),
              ],
            ),

            ...questions
                .asMap()
                .entries
                .map((e) => buildQuestion(e.value, e.key))
                .toList(),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: previewQuiz,
              child: Text("Preview Quiz"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: saveQuiz,
              child: Text("Save Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}