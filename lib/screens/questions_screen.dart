import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals/components/answer_button.dart';
import 'package:meals/data/questions.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:meals/widgets/config.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

Future<List<Question>> fetchQuestions() async {
  final url = Uri.parse(getAll);
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => Question.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load questions');
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  late Future<List<Question>> futureQuestions;
  int currentQuestionIndex = 0;

  @override
  void initState() {
    super.initState();
    futureQuestions = fetchQuestions(); // Call the API
  }

  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Question>>(
      future: futureQuestions,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No questions available'));
        } else {
          final questions = snapshot.data!;
          final currentQuestion = questions[currentQuestionIndex];

          return Center(
            child: Container(
              margin: const EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    currentQuestion.text,
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  ...currentQuestion.answers.map((answer) {
                    return AnswerButton(
                      text: answer,
                      onTap: () {
                        answerQuestion(answer);
                      },
                    );
                  })
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
