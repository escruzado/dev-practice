import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    required this.chosenAnswers,
    required this.onRestartQuiz,
    super.key,
  });
  final List<String> chosenAnswers;
  final void Function() onRestartQuiz;

  List<Map<String, Object>> get summaryData {
    final List<Map<String, Object>> summary = [];

    for (int i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'user_answer': chosenAnswers[i],
        'correct_answer': questions[i].answers[0],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final numtotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data) {
      return data['correct_answer'] == data['user_answer'];
    }).length;

    return Container(
      margin: const EdgeInsets.all(40),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'You\'ve answered $numCorrectQuestions out of $numtotalQuestions correctly!',
            style: GoogleFonts.lato(color: Colors.purple[50], fontSize: 16),
          ),
          const SizedBox(height: 24),
          QuestionsSummary(summaryData),
          const SizedBox(height: 24),
          TextButton.icon(
            onPressed: onRestartQuiz,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              alignment: Alignment.center,
            ),
            icon: const Icon(Icons.refresh, size: 24),
            label: Text(
              'Restart Quiz',
              style: GoogleFonts.lato(height: 1, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
