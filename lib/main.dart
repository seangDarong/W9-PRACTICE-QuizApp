import 'package:flutter/material.dart';
import 'data/data.dart';
import 'model/model.dart';
import 'Ui/screen/questionScreen.dart';
import 'Ui/screen/resultScreen.dart';
import 'Ui/screen/startScreen.dart';

class QuizApp extends StatefulWidget {
  final Quiz quiz;

  const QuizApp({super.key, required this.quiz});

  @override
  State<QuizApp> createState() {
    return _QuizAppState();
  }
}

class _QuizAppState extends State<QuizApp> {
  String currentScreen = "startScreen";
  List<String> selectedAnswer = [];

  void switchToQuestionScreen() {
    setState(() {
      currentScreen = 'questionScreen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswer.add(answer);

    if (selectedAnswer.length == widget.quiz.question.length) {
      setState(() {
        currentScreen = 'resultScreen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswer = [];
      currentScreen = 'startScreen';
    });
  }

  @override
  Widget build(context) {
    late Widget screenWidget;

    if (currentScreen == 'startScreen') {
      screenWidget = StartScreen(startQuiz: switchToQuestionScreen);
    } else if (currentScreen == 'questionScreen') {
      screenWidget = QuestionScreen(
        quiz: widget.quiz,
        onSelectAnswer: chooseAnswer,
      );
    } else {
      screenWidget = ResultScreen(
        quiz: widget.quiz,
        playerAnswers: selectedAnswer,
        onRestart: restartQuiz,
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(color: Colors.blue),
          child: screenWidget,
        ),
      ),
    );
  }
}

void main() {
  runApp(QuizApp(quiz: quiz2)); 
}
