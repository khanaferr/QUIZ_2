class QuizQuestion {
  final String text;
  final List<String> answers;
  final String correctAnswer;
  final List<String> shuffledAnswers;

  QuizQuestion({
    required this.text,
    required this.answers,
    required this.correctAnswer,
  }) : shuffledAnswers = List.of(answers)..shuffle();
}