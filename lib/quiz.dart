import 'package:flutter/material.dart';
import 'answer.dart';
import 'question.dart';
import 'score.dart';

class Quiz extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => QuizState();
}

class QuizState extends State<Quiz> {
  int currentQuestionIndex = 0;
  int score = 0;

  void resetQuiz() {
  setState(() {
    currentQuestionIndex = 0;
    score = 0;
  });
}

  final quiz = [
  {
    'question': 'Q 1 - Which of the following is true about Java 8 Stream API?',
    'answers': [
      {
        'answer': 'A - Streams can be used to perform aggregate operations on collections.',
        'correct': false
      },
      {
        'answer': 'B - Streams support lazy evaluation and can be parallelized easily.',
        'correct': false
      },
      {
        'answer': 'C - Both of the above.',
        'correct': true
      },
      {
        'answer': 'D - Streams replace Collections in Java.',
        'correct': false
      },
    ],
  },
  {
    'question': 'Q 2 - Which of the following is a valid functional interface in Java?',
    'answers': [
      {
        'answer': 'A - Runnable',
        'correct': false
      },
      {
        'answer': 'B - Comparator',
        'correct': false
      },
      {
        'answer': 'C - Both A and B',
        'correct': true
      },
      {
        'answer': 'D - None of the above',
        'correct': false
      },
    ],
  }
];


  void answerQuestion(bool correct) {
    if (correct) score++;

    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currentQuestionIndex < quiz.length) {
      return Column(
        children: [
          Question(quiz[currentQuestionIndex]['question'] as String),
          ...(quiz[currentQuestionIndex]['answers'] as List<Map<String, Object>>).map((answer) {
            return Answer(() => answerQuestion(answer['correct'] == true), answer['answer'] as String);
          }).toList(),
        ],
      );
    } else {
      return Score(score, resetQuiz,quiz.length);
    }
  }
}
