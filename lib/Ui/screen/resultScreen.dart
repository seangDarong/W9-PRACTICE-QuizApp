import 'package:flutter/material.dart';
import 'package:quizapp/model/model.dart';
import '../widget/button.dart';
import '../widget/resultCard.dart';
import '../../data/data.dart';

class ResultScreen extends StatelessWidget {
  final Quiz quiz;
  final List<String> playerAnswers;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.playerAnswers,
    required this.onRestart, required this.quiz,
  });

  @override
  Widget build(BuildContext context) {
    int correct = 0;
    for (int i = 0; i < quiz.question.length; i++) {
      String answer = i < playerAnswers.length ? playerAnswers[i] : '';
      if (answer == quiz.question[i].choice[quiz.question[i].correctIndex]) {
        correct++;
      }
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "You answered $correct out of ${quiz.question.length}",
            style: const TextStyle(color: Colors.white, fontSize: 32),
          ),
          const SizedBox(height: 20),

          
          ...quiz.question
              .map((question) {
                int index = quiz.question.indexOf(question);
                String answer =
                    index < playerAnswers.length ? playerAnswers[index] : '';
                return ResultCard(
                  question: question,
                  playerAnswer: answer,
                  index: index,
                );
              }),
              

          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: AppButton(text: "Back to start", onTap: onRestart),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
