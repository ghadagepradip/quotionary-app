import 'package:get/get.dart';
import '../models/questionnaire_model.dart';
import '../services/mock_api_service.dart';

class HomeController extends GetxController {
  var questionnaires = <QuestionnaireModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchQuestionnaires();
  }

  void fetchQuestionnaires() {
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      questionnaires.value = MockApiService.getQuestionnaires();
      isLoading.value = false;
    });
  }
}
