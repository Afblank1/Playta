class LessonQuiz {
  final String question;
  final List<String> choices;
  final int correctIndex;

  const LessonQuiz({required this.question, required this.choices, required this.correctIndex});
}

const lessonQuizzes = <String, LessonQuiz>{
  'intro': LessonQuiz(
    question: 'Which three pillars best describe data science?',
    choices: [
      'Programming, statistics, domain knowledge',
      'Networking, cryptography, hardware design',
      'Accounting, HR, operations',
      'Drawing, music, dance',
    ],
    correctIndex: 0,
  ),
};