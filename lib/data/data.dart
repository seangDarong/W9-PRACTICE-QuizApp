import '../model/model.dart';

final quiz1 = Quiz(
  title: "Testing",
  question: [
    Question(
      title: "Who is the best teacher?",
      choice: ["Ronan", "Hongly", "Leangsiv"],
      correctIndex: 0, 
    ),
    Question(
      title: "Who developed Flutter?",
      choice: ["Microsoft", "Apple", "Google"],
      correctIndex: 2, 
    ),
    Question(
      title: "What type of widget never changes?",
      choice: ["Stateful", "Stateless", "Both"],
      correctIndex: 1,
    ),
  ],
);

final quiz2 = Quiz(
  title: "Flutter & Teachers Quiz",
  question: [
    Question(
      title: "Who is the best teacher?",
      choice: ["Ronan", "Hongly", "Leangsiv"],
      correctIndex: 0,
    ),
    Question(
      title: "What is the best color?",
      choice: ["Blue", "Red", "Green"],
      correctIndex: 0,
    ),
    Question(
      title: "Who developed Flutter?",
      choice: ["Microsoft", "Apple", "Google"],
      correctIndex: 2,
    ),
  ],
);
