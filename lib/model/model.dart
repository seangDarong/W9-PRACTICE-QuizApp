import 'package:uuid/uuid.dart';
final uuid = Uuid();
class Quiz {
  final String id;
  final String title;
  final List<Question> question;

  Quiz({String? id,required this.title, required this.question}) : id = id ?? uuid.v4();
}

class Question {
  final String id;
  final String title;
  final List<String> choice; 
  final int correctIndex;

  Question({String? id,required this.title, required this.choice, required this.correctIndex}) : id = id ?? uuid.v4();
}

class Answer {
  final String questionId;
  final int selectedIndex;

  Answer({required this.questionId,required this.selectedIndex});
}

class Player {
  final String name;
  final List<Answer> answer = [];
  Player({required this.name});
}