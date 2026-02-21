import '../models/questionnaire_model.dart';

class MockApiService {
  static List<QuestionnaireModel> getQuestionnaires() {
    return [
      QuestionnaireModel(
        id: '1',
        title: 'Customer Satisfaction Survey',
        description: 'Help us improve our services by sharing your experience.',
        questions: [
          Question(
            questionText: 'How would you rate our overall service?',
            options: ['Excellent', 'Good', 'Average', 'Poor'],
          ),
          Question(
            questionText: 'How likely are you to recommend us to a friend?',
            options: ['Very Likely', 'Somewhat Likely', 'Not Likely'],
          ),
          Question(
            questionText: 'How satisfied are you with our response time?',
            options: ['Very Satisfied', 'Satisfied', 'Neutral', 'Dissatisfied'],
          ),
          Question(
            questionText: 'Which area needs the most improvement?',
            options: ['Customer Support', 'Product Quality', 'Delivery Speed', 'Pricing'],
          ),
          Question(
            questionText: 'How often do you use our services?',
            options: ['Daily', 'Weekly', 'Monthly', 'Rarely'],
          ),
        ],
      ),
      QuestionnaireModel(
        id: '2',
        title: 'Employee Wellness Check',
        description: 'A quick survey to understand how our team is doing.',
        questions: [
          Question(
            questionText: 'How would you rate your work-life balance?',
            options: ['Excellent', 'Good', 'Fair', 'Poor'],
          ),
          Question(
            questionText: 'Do you feel valued at work?',
            options: ['Strongly Agree', 'Agree', 'Neutral', 'Disagree'],
          ),
          Question(
            questionText: 'How stressed do you feel on a typical workday?',
            options: ['Not stressed', 'Mildly stressed', 'Moderately stressed', 'Very stressed'],
          ),
          Question(
            questionText: 'Are you satisfied with your current role?',
            options: ['Yes', 'Somewhat', 'No'],
          ),
          Question(
            questionText: 'What would improve your work experience?',
            options: ['Better communication', 'Flexible hours', 'More recognition', 'Training opportunities'],
          ),
        ],
      ),
      QuestionnaireModel(
        id: '3',
        title: 'Product Feedback Form',
        description: 'Tell us what you think about our latest product launch.',
        questions: [
          Question(
            questionText: 'How did you hear about our product?',
            options: ['Social Media', 'Friend/Family', 'Advertisement', 'Search Engine'],
          ),
          Question(
            questionText: 'How easy was it to use the product?',
            options: ['Very Easy', 'Easy', 'Moderate', 'Difficult'],
          ),
          Question(
            questionText: 'Would you purchase this product again?',
            options: ['Definitely', 'Probably', 'Not Sure', 'No'],
          ),
          Question(
            questionText: 'How would you rate the value for money?',
            options: ['Excellent', 'Good', 'Average', 'Poor'],
          ),
          Question(
            questionText: 'What feature do you like the most?',
            options: ['Design', 'Performance', 'Price', 'Durability'],
          ),
        ],
      ),
      QuestionnaireModel(
        id: '4',
        title: 'Event Feedback Survey',
        description: 'Share your thoughts on the recent event you attended.',
        questions: [
          Question(
            questionText: 'How would you rate the event overall?',
            options: ['Outstanding', 'Good', 'Average', 'Below Average'],
          ),
          Question(
            questionText: 'Was the event well organized?',
            options: ['Yes, very much', 'Mostly', 'Somewhat', 'Not at all'],
          ),
          Question(
            questionText: 'How was the quality of speakers/presenters?',
            options: ['Excellent', 'Good', 'Fair', 'Poor'],
          ),
          Question(
            questionText: 'Would you attend a similar event again?',
            options: ['Definitely', 'Maybe', 'Unlikely'],
          ),
          Question(
            questionText: 'How did you find the venue?',
            options: ['Great location', 'Convenient', 'Okay', 'Inconvenient'],
          ),
        ],
      ),
    ];
  }
}
