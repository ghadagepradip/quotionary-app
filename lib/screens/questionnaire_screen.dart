import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/questionnaire_controller.dart';
import '../models/questionnaire_model.dart';

class QuestionnaireScreen extends StatelessWidget {
  QuestionnaireScreen({super.key});

  final QuestionnaireController _controller = Get.put(QuestionnaireController());

  @override
  Widget build(BuildContext context) {
    final QuestionnaireModel questionnaire = Get.arguments as QuestionnaireModel;
    _controller.setQuestionnaire(questionnaire);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: Text(
          questionnaire.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E2432),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1E2432)),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: questionnaire.questions.length,
              itemBuilder: (context, qIndex) {
                return _buildQuestionCard(questionnaire.questions[qIndex], qIndex);
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Obx(() => SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _controller.isSubmitting.value
                  ? null
                  : () => _controller.submitAnswers(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A6CF7),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: _controller.isSubmitting.value
                  ? const SizedBox(
                      width: 22, height: 22,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                    )
                  : const Text(
                      'Submit Answers',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
              ),
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Question question, int questionIndex) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A6CF7).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    '${questionIndex + 1}',
                    style: const TextStyle(
                      color: Color(0xFF4A6CF7),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  question.questionText,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E2432),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          ...List.generate(question.options.length, (optIndex) {
            return Obx(() {
              bool isSelected = _controller.selectedAnswers[questionIndex] == optIndex;

              return GestureDetector(
                onTap: () => _controller.selectAnswer(questionIndex, optIndex),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                      ? const Color(0xFF4A6CF7).withValues(alpha: 0.08)
                      : const Color(0xFFF8F9FC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected
                        ? const Color(0xFF4A6CF7)
                        : const Color(0xFFE8ECF4),
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                              ? const Color(0xFF4A6CF7)
                              : const Color(0xFFCBCED8),
                            width: 2,
                          ),
                        ),
                        child: isSelected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF4A6CF7),
                                ),
                              ),
                            )
                          : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          question.options[optIndex],
                          style: TextStyle(
                            fontSize: 14,
                            color: isSelected
                              ? const Color(0xFF4A6CF7)
                              : const Color(0xFF5A5F72),
                            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            });
          }),
        ],
      ),
    );
  }
}
