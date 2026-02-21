import 'package:get/get.dart';
import '../models/submission_model.dart';
import '../services/storage_service.dart';

class ProfileController extends GetxController {
  final StorageService _storage = StorageService();

  var submissions = <SubmissionModel>[].obs;
  var totalSubmissions = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadSubmissions();
  }

  void loadSubmissions() {
    var data = _storage.getAllSubmissions();
    submissions.value = data;
    totalSubmissions.value = data.length;
  }

  void refreshData() {
    loadSubmissions();
  }
}
