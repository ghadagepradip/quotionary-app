class Question {
  final String questionText;
  final List<String> options;

  Question({required this.questionText, required this.options});
}

class QuestionnaireModel {
  final String id;
  final String title;
  final String description;
  final List<Question> questions;

  QuestionnaireModel({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });
}
