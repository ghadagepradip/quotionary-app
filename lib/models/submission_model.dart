class SubmissionModel {
  final String questionnaireId;
  final String questionnaireName;
  final Map<String, String> answers;
  final DateTime submittedAt;
  final double lat;
  final double lng;

  SubmissionModel({
    required this.questionnaireId,
    required this.questionnaireName,
    required this.answers,
    required this.submittedAt,
    required this.lat,
    required this.lng,
  });

  Map<String, dynamic> toMap() {
    return {
      'questionnaireId': questionnaireId,
      'questionnaireName': questionnaireName,
      'answers': answers,
      'submittedAt': submittedAt.toIso8601String(),
      'lat': lat,
      'lng': lng,
    };
  }

  factory SubmissionModel.fromMap(Map<dynamic, dynamic> map) {
    Map<String, String> parsedAnswers = {};
    if (map['answers'] != null) {
      (map['answers'] as Map).forEach((key, value) {
        parsedAnswers[key.toString()] = value.toString();
      });
    }

    return SubmissionModel(
      questionnaireId: map['questionnaireId'] ?? '',
      questionnaireName: map['questionnaireName'] ?? '',
      answers: parsedAnswers,
      submittedAt: DateTime.parse(map['submittedAt']),
      lat: (map['lat'] ?? 0.0).toDouble(),
      lng: (map['lng'] ?? 0.0).toDouble(),
    );
  }
}
