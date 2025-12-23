import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'screens/questions_screen.dart';
import 'screens/result_screen.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  List<String> selectedAnswers = List.filled(questions.length, "");
  String activeScreenName = "questions-screen";

  void _restart() {
    setState(() {
      selectedAnswers = List.filled(questions.length, "");
      activeScreenName = 'questions-screen';
    });
  }

  void _chooseAnswer(int questionIndex, String answer) {
    setState(() {
      selectedAnswers[questionIndex] = answer;
    });

    if (!selectedAnswers.contains("")) {
      setState(() {
        activeScreenName = 'result-screen';
      });
    }
  }

  int get _score {
    int score = 0;
    for (var i = 0; i < questions.length; i++) {
      if (questions[i].correctAnswer == selectedAnswers[i]) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen = QuestionsScreen(onSelectAnswer: _chooseAnswer);

    if (activeScreenName == 'result-screen') {
      activeScreen = ResultScreen(onRestart: _restart, score: _score);
    }

    return Scaffold(
      backgroundColor: Colors.green,
      body: SafeArea(child: activeScreen),
    );
  }
}
