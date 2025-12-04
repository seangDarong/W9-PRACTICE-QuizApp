import 'package:flutter/material.dart';
import 'package:quizapp/model/model.dart';
import '../widget/button.dart';

class QuestionScreen extends StatefulWidget {
  final void Function(String) onSelectAnswer;
  final Quiz quiz;

  const QuestionScreen({
    super.key,
    required this.onSelectAnswer,
    required this.quiz,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentQuestionIndex = 0;

  void nextQuestion() {
    setState(() {
      currentQuestionIndex++;
    });
  }

  void answerQuestion(String answer) {
    widget.onSelectAnswer(answer);
    nextQuestion();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.quiz.question[currentQuestionIndex];
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              currentQuestion.title,
              style: const TextStyle(fontSize: 32, color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          ...currentQuestion.choice.map((answer) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: AppButton(
                width: 200,
                text: answer,
                onTap: () {
                  answerQuestion(answer);
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
