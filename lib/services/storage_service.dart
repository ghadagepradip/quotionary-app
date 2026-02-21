import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';
import '../models/submission_model.dart';

class StorageService {
  static const String _userBox = 'userBox';
  static const String _submissionsBox = 'submissionsBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_userBox);
    await Hive.openBox(_submissionsBox);
  }

  Future<void> saveUser(UserModel user) async {
    var box = Hive.box(_userBox);
    await box.put('currentUser', user.toMap());
  }

  UserModel? getUser() {
    var box = Hive.box(_userBox);
    var userData = box.get('currentUser');
    if (userData != null) {
      return UserModel.fromMap(Map<dynamic, dynamic>.from(userData));
    }
    return null;
  }

  Future<void> clearUser() async {
    var box = Hive.box(_userBox);
    await box.delete('currentUser');
  }

  Future<void> registerUser(UserModel user) async {
    var box = Hive.box(_userBox);
    List<dynamic> users = box.get('registeredUsers', defaultValue: []);
    List<Map<dynamic, dynamic>> usersList = List<Map<dynamic, dynamic>>.from(users);

    bool exists = usersList.any((u) => u['phone'] == user.phone);
    if (exists) {
      throw Exception('User with this phone already exists');
    }

    usersList.add(user.toMap());
    await box.put('registeredUsers', usersList);
  }

  bool validateLogin(String phone, String password) {
    var box = Hive.box(_userBox);
    List<dynamic> users = box.get('registeredUsers', defaultValue: []);
    
    for (var u in users) {
      if (u['phone'] == phone && u['password'] == password) {
        return true;
      }
    }
    return false;
  }


  Future<void> saveSubmission(SubmissionModel submission) async {
    var box = Hive.box(_submissionsBox);
    List<dynamic> submissions = box.get('allSubmissions', defaultValue: []);
    List<Map<dynamic, dynamic>> submissionsList = List<Map<dynamic, dynamic>>.from(submissions);
    submissionsList.add(submission.toMap());
    await box.put('allSubmissions', submissionsList);
  }

  List<SubmissionModel> getAllSubmissions() {
    var box = Hive.box(_submissionsBox);
    List<dynamic> submissions = box.get('allSubmissions', defaultValue: []);
    
    return submissions.map((s) {
      return SubmissionModel.fromMap(Map<dynamic, dynamic>.from(s));
    }).toList();
  }

  int getSubmissionCount() {
    return getAllSubmissions().length;
  }
}
