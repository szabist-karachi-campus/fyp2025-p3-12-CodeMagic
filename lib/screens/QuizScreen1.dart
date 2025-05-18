import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:rive/rive.dart';

class QuizScreen1 extends StatefulWidget {
  const QuizScreen1({super.key});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen1> {
  List _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  List<String?> _selectedAnswers = [];

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    final response =
        await http.get(Uri.parse('http://192.168.18.160:3000/questions1'));
    if (response.statusCode == 200) {
      setState(() {
        _questions = json.decode(response.body);
        // Initialize selected answers list
        _selectedAnswers = List.filled(_questions.length, null);
      });
    } else {
      throw Exception('Failed to load questions');
    }
  }

  void _checkAnswer(String selectedAnswer) {
    setState(() {
      // Update the selected answer for the current question
      _selectedAnswers[_currentIndex] = selectedAnswer;

      // Update the score only if the first answer is correct
      if (_questions[_currentIndex]['answer'] == selectedAnswer &&
          _selectedAnswers[_currentIndex] == null) {
        _score++;
      }
    });
  }

  void _goToNextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    }
  }

  void _goToPreviousQuestion() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedAnswers = List.filled(_questions.length, null);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Show results screen if the quiz is complete
    if (_currentIndex >= _questions.length) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Quiz Completed',
            style: TextStyle(color: Colors.white),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Your Score: $_score / ${_questions.length}',
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: _resetQuiz,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 2, 49, 129), // Base color
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      // Light shadow
                      const BoxShadow(
                        color: Colors.white,
                        offset: Offset(-4, -4),
                        blurRadius: 6,
                      ),
                      // Dark shadow
                      BoxShadow(
                        color: Colors.grey.shade600,
                        offset: const Offset(4, 4),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: const Text(
                    "Retry Quiz",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Text color
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 2, 49, 129), // Base color
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      // Light shadow
                      const BoxShadow(
                        color: Colors.white,
                        offset: Offset(-4, -4),
                        blurRadius: 6,
                      ),
                      // Dark shadow
                      BoxShadow(
                        color: Colors.grey.shade600,
                        offset: const Offset(4, 4),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: const Text(
                    "Back to Home",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Text color
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Quiz 2',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 200, // Adjust height as needed
            child: RiveAnimation.asset('lib/assets/new_file.riv'),
          ),
          Text(
            'Question ${_currentIndex + 1} / ${_questions.length}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Text(
            _questions[_currentIndex]['question'],
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ..._questions[_currentIndex]['options'].map<Widget>((option) {
            bool isSelected = _selectedAnswers[_currentIndex] == option;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: SizedBox(
                width: double.infinity, // Make all buttons occupy full width
                child: ElevatedButton(
                  onPressed: () => _checkAnswer(option),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected
                        ? const Color.fromARGB(255, 2, 49, 129)
                        : Colors.blue,
                  ),
                  child: Text(
                    option,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: _currentIndex > 0 ? _goToPreviousQuestion : null,
                child: const Text('Previous'),
              ),
              ElevatedButton(
                onPressed: _currentIndex < _questions.length - 1
                    ? _goToNextQuestion
                    : () {
                        setState(() {
                          _currentIndex++;
                        });
                      },
                child: const Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
