import 'package:get/get.dart';
import '../models/questionnaire_model.dart';
import '../models/submission_model.dart';
import '../services/storage_service.dart';
import '../services/location_service.dart';

class QuestionnaireController extends GetxController {
  final StorageService _storageService = StorageService();

  late QuestionnaireModel questionnaire;
  var selectedAnswers = <int, int>{}.obs;
  var isSubmitting = false.obs;

  void setQuestionnaire(QuestionnaireModel q) {
    questionnaire = q;
    selectedAnswers.clear();
  }

  void selectAnswer(int questionIndex, int optionIndex) {
    selectedAnswers[questionIndex] = optionIndex;
  }

  bool isAllAnswered() {
    return selectedAnswers.length == questionnaire.questions.length;
  }

  Future<void> submitAnswers() async {
    if (!isAllAnswered()) {
      Get.snackbar('Incomplete', 'Please answer all questions before submitting');
      return;
    }

    isSubmitting.value = true;

    try {
      Map<String, double> location = await LocationService.getCurrentLocation();

      Map<String, String> answersMap = {};
      selectedAnswers.forEach((qIndex, optIndex) {
        String questionTxt = questionnaire.questions[qIndex].questionText;
        String selectedOpt = questionnaire.questions[qIndex].options[optIndex];
        answersMap[questionTxt] = selectedOpt;
      });

      SubmissionModel submission = SubmissionModel(
        questionnaireId: questionnaire.id,
        questionnaireName: questionnaire.title,
        answers: answersMap,
        submittedAt: DateTime.now(),
        lat: location['lat']!,
        lng: location['lng']!,
      );

      await _storageService.saveSubmission(submission);

      Get.snackbar('Success', 'Your response has been submitted!');

      await Future.delayed(const Duration(milliseconds: 600));
      Get.back();
    } catch (e) {
      Get.snackbar('Error', 'Failed to submit. Please try again.');
    } finally {
      isSubmitting.value = false;
    }
  }
}
