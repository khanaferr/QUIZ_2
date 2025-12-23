import 'package:flutter/material.dart';
import '../data/questions.dart';
import '../widgets/question_item.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final Function(int, String) onSelectAnswer;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          children: [
            ...questions.asMap().entries.map((entry) {
              int qIndex = entry.key;
              var question = entry.value;

              return QuestionItem(
                questionIndex: qIndex,
                question: question,
                onSelectAnswer: onSelectAnswer,
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
