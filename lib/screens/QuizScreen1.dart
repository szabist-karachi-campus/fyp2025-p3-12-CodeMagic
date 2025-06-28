// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:jwt_decoder/jwt_decoder.dart';
// import 'package:meals/widgets/config.dart';
// import 'dart:convert';
// import 'package:rive/rive.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// class QuizScreen1 extends StatefulWidget {
//   final String token;
//   const QuizScreen1({required this.token,super.key});

//   @override
//   _QuizScreenState createState() => _QuizScreenState();
// }

// class _QuizScreenState extends State<QuizScreen1> {
//   List _questions = [];
//   int _currentIndex = 0;
//   int _score = 0;
//   List<String?> _selectedAnswers = [];
//   late SharedPreferences prefs;
//   late String userId;


//   @override
//   void initState() {
//     super.initState();
//     fetchQuestions();
//      Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    
//     userId = jwtDecodedToken['_id'];
//   }

//   void initSharedPref() async {
//     prefs = await SharedPreferences.getInstance();
//   }

//   Future<void> fetchQuestions() async {
//     final response =
//         await http.get(Uri.parse(quiz1));
//     if (response.statusCode == 200) {
//       setState(() {
//         _questions = json.decode(response.body);
//         // Initialize selected answers list
//         _selectedAnswers = List.filled(_questions.length, null);
//       });
//     } else {
//       throw Exception('Failed to load questions');
//     }
//   }

//  void _checkAnswer(String selectedAnswer) {
//   if (_selectedAnswers[_currentIndex] != null) return; // Prevent double answering

//   setState(() {
//     _selectedAnswers[_currentIndex] = selectedAnswer;

//     int correctIndex = _questions[_currentIndex]['answer'];
//     String correctAnswer = _questions[_currentIndex]['options'][correctIndex];

//     if (selectedAnswer == correctAnswer) {
//       _score++;
//     }
//   });
// }


//   void _goToNextQuestion() {
//     if (_currentIndex < _questions.length - 1) {
//       setState(() {
//         _currentIndex++;
//       });
//     }
//   }

//   void _goToPreviousQuestion() {
//     if (_currentIndex > 0) {
//       setState(() {
//         _currentIndex--;
//       });
//     }
//   }

//   // void _resetQuiz() {
//   //   setState(() {
//   //     _currentIndex = 0;
//   //     _score = 0;
//   //     _selectedAnswers = List.filled(_questions.length, null);
//   //   });
//   // }
//   void _resetQuiz() {
//   setState(() {
//     _questions.shuffle(); // Shuffle the question list
//     _currentIndex = 0;
//     _score = 0;
//     _selectedAnswers = List.filled(_questions.length, null);
//   });
// }

// Future<void> _submitScore() async {
//   print(userId);
//   final response = await http.post(
//     Uri.parse(saveScore1),
//     headers: {'Content-Type': 'application/json'},
//     body: jsonEncode({
//       '_id': userId, // Replace with actual user identifier
      
//       'quiz2': _score,
//     }),
//   );

//   if (response.statusCode == 200) {
//     print('Score saved successfully!');
//   } else {
//     print('Failed to save score: ${response.body}');

//   }
// }



//   @override
//   Widget build(BuildContext context) {
     
//     if (_questions.isEmpty) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }



// // Show results screen if the quiz is complete
// if (_currentIndex >= _questions.length) {
//   //String finalmarks = '$_score';
//   _submitScore();
//   return Scaffold(
//     appBar: AppBar(
//       title: const Text(
//         'Quiz Completed',
//         style: TextStyle(color: Colors.white),
//       ),
//       iconTheme: const IconThemeData(color: Colors.white),
//       backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//     ),
//     body: SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Center(
//             child: Text(
//               'Your Score: $_score / ${_questions.length}',
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//           ),
//           const SizedBox(height: 20),
//           ListView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: _questions.length,
//             itemBuilder: (context, index) {
//               final question = _questions[index];
//               final correctAnswer = question['options'][question['answer']];
//               final userAnswer = _selectedAnswers[index];

//               final isCorrect = userAnswer == correctAnswer;

//               return Card(
//                 color: isCorrect ? Colors.green[50] : Colors.red[50],
//                 margin: const EdgeInsets.symmetric(vertical: 8),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Q${index + 1}: ${question['question']}',
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const SizedBox(height: 6),
//                       Text('Correct Answer: $correctAnswer',
//                           style: const TextStyle(color: Colors.green)),
//                       Text(
//                         'Your Answer: ${userAnswer ?? "No answer"}',
//                         style: TextStyle(
//                           color: isCorrect ? Colors.green : Colors.red,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//           const SizedBox(height: 20),
//           Center(
//             child: Column(
//               children: [
//                 TextButton(
//                   onPressed: _resetQuiz,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 12, horizontal: 60),
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(255, 2, 49, 129),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         const BoxShadow(
//                           color: Colors.white,
//                           offset: Offset(-4, -4),
//                           blurRadius: 6,
//                         ),
//                         BoxShadow(
//                           color: Colors.grey.shade600,
//                           offset: const Offset(4, 4),
//                           blurRadius: 6,
//                         ),
//                       ],
//                     ),
//                     child: const Text(
//                       "Retry Quiz",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 12, horizontal: 60),
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(255, 2, 49, 129),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         const BoxShadow(
//                           color: Colors.white,
//                           offset: Offset(-4, -4),
//                           blurRadius: 6,
//                         ),
//                         BoxShadow(
//                           color: Colors.grey.shade600,
//                           offset: const Offset(4, 4),
//                           blurRadius: 6,
//                         ),
//                       ],
//                     ),
//                     child: const Text(
//                       "Back to Home",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text(
//           'Quiz 2',
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const SizedBox(
//             height: 200, // Adjust height as needed
//             child: RiveAnimation.asset('lib/assets/new_file.riv'),
//           ),
//           Text(
//             'Question ${_currentIndex + 1} / ${_questions.length}',
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             _questions[_currentIndex]['question'],
//             style: const TextStyle(fontSize: 18),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 20),
//           ..._questions[_currentIndex]['options'].map<Widget>((option) {
//             bool isSelected = _selectedAnswers[_currentIndex] == option;
//             return Padding(
//               padding: const EdgeInsets.symmetric(vertical: 5),
//               child: SizedBox(
//                 width: double.infinity, // Make all buttons occupy full width
//                 child: ElevatedButton(
//                   onPressed: () => _checkAnswer(option),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: isSelected
//                         ? const Color.fromARGB(255, 2, 49, 129)
//                         : Colors.blue,
//                   ),
//                   child: Text(
//                     option,
//                     style: const TextStyle(
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               ElevatedButton(
//                 onPressed: _currentIndex > 0 ? _goToPreviousQuestion : null,
//                 child: const Text('Previous'),
//               ),
//               ElevatedButton(
//                 onPressed: _currentIndex < _questions.length - 1
//                     ? _goToNextQuestion
//                     : () {
//                         setState(() {
//                           _currentIndex++;
//                         });
//                       },
//                 child: const Text('Next'),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meals/widgets/config.dart';
import 'dart:convert';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizScreen1 extends StatefulWidget {
  final String token;
  const QuizScreen1({required this.token, super.key});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen1> {
  List _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  List<String?> _selectedAnswers = [];
  late SharedPreferences prefs;
  late String userId;

  @override
  void initState() {
    super.initState();
    fetchQuestions();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    userId = jwtDecodedToken['_id'];
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<void> fetchQuestions() async {
    final response = await http.get(Uri.parse(quiz1));
    if (response.statusCode == 200) {
      setState(() {
        _questions = json.decode(response.body);
        _selectedAnswers = List.filled(_questions.length, null);
      });
    } else {
      throw Exception('Failed to load questions');
    }
  }

  void _checkAnswer(String selectedAnswer) {
    if (_selectedAnswers[_currentIndex] != null) return;
    setState(() {
      _selectedAnswers[_currentIndex] = selectedAnswer;
      int correctIndex = _questions[_currentIndex]['answer'];
      String correctAnswer = _questions[_currentIndex]['options'][correctIndex];
      if (selectedAnswer == correctAnswer) _score++;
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
      _questions.shuffle();
      _currentIndex = 0;
      _score = 0;
      _selectedAnswers = List.filled(_questions.length, null);
    });
  }

  Future<void> _submitScore() async {
    final response = await http.post(
      Uri.parse(saveScore1),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'_id': userId, 'quiz2': _score}),
    );

    if (response.statusCode != 200) {
      print('Failed to save score: ${response.body}');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_currentIndex >= _questions.length) {
      _submitScore();
      return Scaffold(
        // appBar: AppBar(
        //   title: const Text('Quiz Completed', style: TextStyle(color: Colors.white)),
        //   backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        //   iconTheme: const IconThemeData(color: Colors.white),
        // ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Your Score: $_score / ${_questions.length}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _questions.length,
                itemBuilder: (context, index) {
                  final question = _questions[index];
                  final correctAnswer = question['options'][question['answer']];
                  final userAnswer = _selectedAnswers[index];
                  final isCorrect = userAnswer == correctAnswer;

                  return Card(
                    color: isCorrect ? Colors.green[50] : Colors.red[50],
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Q${index + 1}: ${question['question']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text('Correct Answer: $correctAnswer', style: const TextStyle(color: Colors.green)),
                          Text(
                            'Your Answer: ${userAnswer ?? "No answer"}',
                            style: TextStyle(
                              color: isCorrect ? Colors.green : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    _button("Retry Quiz", _resetQuiz),
                    const SizedBox(height: 10),
                    _button("Back to Home", () => Navigator.pop(context)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   title: const Text('Quiz 2', style: TextStyle(color: Colors.white)),
      //   backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
      //   iconTheme: const IconThemeData(color: Colors.white),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(
                height: 200,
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
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _checkAnswer(option),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected
                            ? const Color.fromARGB(255, 2, 49, 129)
                            : Colors.blue,
                      ),
                      child: Text(option, style: const TextStyle(color: Colors.white)),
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
                        : () => setState(() => _currentIndex++),
                    child: const Text('Next'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(String text, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 2, 49, 129),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            const BoxShadow(color: Colors.white, offset: Offset(-4, -4), blurRadius: 6),
            BoxShadow(color: Colors.grey.shade600, offset: const Offset(4, 4), blurRadius: 6),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
