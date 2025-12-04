import 'package:flutter/material.dart';
import '../widget/button.dart';
class StartScreen extends StatelessWidget {
  final VoidCallback startQuiz;
  const StartScreen({super.key, required this.startQuiz});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Padding(
          padding: EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
            Icons.question_mark_rounded,
            size: 120,
            color: Colors.white,
          ),
          Icon(
            Icons.question_mark_rounded,
            size: 120,
            color: Colors.white,
          ),
          Icon(
            Icons.question_mark_rounded,
            size: 120,
            color: Colors.white,
          ),
            ],
          )
        ),
        Icon(
            Icons.flutter_dash_outlined,
            size: 120,
            color: Colors.white,
          ),
        const SizedBox(height: 15),
        AppButton(text: "Start Quiz", onTap: startQuiz)
      ],
    ));
  }
}
