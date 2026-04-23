import 'package:flutter/material.dart';

class QuestionPreviewScreen extends StatefulWidget {
  final List<Map<String, dynamic>> questions;

  const QuestionPreviewScreen(this.questions, {super.key});

  @override
  State<QuestionPreviewScreen> createState() =>
      _QuestionPreviewScreenState();
}

class _QuestionPreviewScreenState extends State<QuestionPreviewScreen> {
  int current = 0;
  Map<int, String> answers = {};
  Set<int> review = {};

  @override
  Widget build(BuildContext context) {
    var q = widget.questions[current];

    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz Preview"),
      ),

      body: Row(
        children: [
          // 🔥 LEFT SIDE QUESTION
          Expanded(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Question ${current + 1}",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),

                      SizedBox(height: 10),

                      Text(
                        q['question'] ?? "",
                        style: TextStyle(fontSize: 16),
                      ),

                      SizedBox(height: 10),

                      // ✅ IMAGE SUPPORT
                      if (q['image'] != null &&
                          q['image'].toString().isNotEmpty)
                        Center(
                          child: Image.network(
                            q['image'],
                            height: 150,
                          ),
                        ),

                      SizedBox(height: 20),

                      // ✅ OPTIONS
                      Expanded(
                        child: ListView(
                          children: (q['options'] as List)
                              .map<Widget>((opt) {
                            return Card(
                              child: RadioListTile(
                                title: Text(opt),
                                value: opt,
                                groupValue: answers[current],
                                onChanged: (val) {
                                  setState(() {
                                    answers[current] = val.toString();
                                  });
                                },
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      // ✅ NAVIGATION
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: current > 0
                                ? () => setState(() => current--)
                                : null,
                            child: Text("Previous"),
                          ),

                          ElevatedButton(
                            onPressed: () {
                              if (current <
                                  widget.questions.length - 1) {
                                setState(() => current++);
                              }
                            },
                            child: Text("Next"),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          setState(() {
                            review.add(current);
                          });
                        },
                        child: Text("Mark for Review"),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 🔥 RIGHT SIDE PALETTE
          Expanded(
            flex: 1,
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3),
              itemCount: widget.questions.length,
              itemBuilder: (_, i) {
                Color color;

                if (review.contains(i)) {
                  color = Colors.orange;
                } else if (answers.containsKey(i)) {
                  color = Colors.green;
                } else {
                  color = Colors.grey;
                }

                return GestureDetector(
                  onTap: () => setState(() => current = i),
                  child: Container(
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "${i + 1}",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}