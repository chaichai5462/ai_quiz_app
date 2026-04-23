import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final db = FirebaseFirestore.instance;

  Future<void> createQuiz(String title) async {
    await db.collection('quizzes').add({
      'title': title,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getQuizzes() {
    return db.collection('quizzes').snapshots();
  }

  Future<void> addQuestion(String quizId, Map<String, dynamic> data) async {
    await db.collection('questions').add({
      ...data,
      'quizId': quizId,
    });
  }
}