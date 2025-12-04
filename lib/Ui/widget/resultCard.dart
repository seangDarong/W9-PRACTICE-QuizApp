import 'package:flutter/material.dart';
import '../../model/model.dart';

class ResultCard extends StatelessWidget {
  final Question question;
  final String playerAnswer;
  final int index;

  const ResultCard({
    super.key,
    required this.question,
    required this.playerAnswer,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final correctAnswer = question.choice[question.correctIndex];
    final isCorrect = playerAnswer == correctAnswer;

    Color circleColor = isCorrect ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: circleColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(color: Colors.white, fontSize: 23),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  question.title,
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: question.choice.map((choiceText) {
              bool isCorrectChoice = choiceText == correctAnswer;
              bool isPlayerChoiceWrong =
                  choiceText == playerAnswer && !isCorrectChoice;

              Color textColor = Colors.black;
              FontWeight fontWeight = FontWeight.normal;
              Icon? icon;

              if (isCorrectChoice) {
                textColor = Colors.lightGreenAccent;
                fontWeight = FontWeight.bold;
                icon = const Icon(Icons.check, color: Colors.black, size: 18);
              } else if (isPlayerChoiceWrong) {
                textColor = Colors.red;
                fontWeight = FontWeight.bold;
                icon = const Icon(Icons.close, color: Colors.red, size: 18);
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    icon ?? const SizedBox(width: 18),
                    const SizedBox(width: 8),
                    Text(
                      choiceText,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: fontWeight,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
