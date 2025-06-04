import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meals/widgets/config.dart';

class TicTacToeScreen extends StatefulWidget {
  final String token;
  const TicTacToeScreen({required this.token, super.key});

  @override
  _TicTacToeScreenState createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _isLoading = true;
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

  Future<void> fetchQuestions() async {
    try {
      final mcqResponse = await http.get(Uri.parse(quiz2));
      if (mcqResponse.statusCode == 200) {
        setState(() {
          _questions = json.decode(mcqResponse.body);
          _selectedAnswers = List.filled(_questions.length, null);
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load questions');
      }
    } catch (e) {
      print('Error fetching questions: $e');
    }
  }

  void _checkAnswer(String selectedAnswer) {
    if (_selectedAnswers[_currentIndex] != null) return;

    setState(() {
      _selectedAnswers[_currentIndex] = selectedAnswer;
      int correctIndex = _questions[_currentIndex]['answer'];
      String correctAnswer = _questions[_currentIndex]['options'][correctIndex];
      if (selectedAnswer == correctAnswer) {
        _score++;
      }
    });
  }

  void _goToNextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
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
      Uri.parse(saveProject),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'_id': userId, 'project': _score}),
    );

    if (response.statusCode == 200) {
      print('Score saved successfully!');
    } else {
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
        appBar: AppBar(
          title: const Text('Quiz Completed', style: TextStyle(color: Colors.white)),
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        ),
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
                          Text('Q${index + 1}: ${question['question']}',
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text('Correct Answer: $correctAnswer',
                              style: const TextStyle(color: Colors.green)),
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
                    TextButton(
                      onPressed: _resetQuiz,
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 2, 49, 129),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            const BoxShadow(
                              color: Colors.white,
                              offset: Offset(-4, -4),
                              blurRadius: 6,
                            ),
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
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 2, 49, 129),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            const BoxShadow(
                              color: Colors.white,
                              offset: Offset(-4, -4),
                              blurRadius: 6,
                            ),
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
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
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
      appBar: AppBar(
        title: const Text('Tic Tac Toe', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // C Code at the top
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 236, 236, 236),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueGrey, width: 1),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  _cCode,
                  style: const TextStyle(fontFamily: 'Courier', fontSize: 12),
                ),
              ),
            ),
            const SizedBox(height: 20),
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
                  onPressed: _goToNextQuestion,
                  child: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

const String _cCode = '''
#include <stdio.h>

char board[3][3];
char currentPlayer = 'X';

void initializeBoard() {
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            board[i][j] = '1' + (i * 3 + j);
        }
    }
}

void printBoard() {
    printf("\\n");
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            printf(" %c ", board[i][j]);
            if (j < 2) printf("|");
        }
        printf("\\n");
        if (i < 2) printf("---|---|---\\n");
    }
    printf("\\n");
}

int isWinner() {
    for (int i = 0; i < 3; i++) {
        if (board[i][0] == board[i][1] && board[i][1] == board[i][2]) return 1;
        if (board[0][i] == board[1][i] && board[1][i] == board[2][i]) return 1;
    }
    if (board[0][0] == board[1][1] && board[1][1] == board[2][2]) return 1;
    if (board[0][2] == board[1][1] && board[1][1] == board[2][0]) return 1;
    return 0;
}

int isDraw() {
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            if (board[i][j] != 'X' && board[i][j] != 'O') return 0;
        }
    }
    return 1;
}

void makeMove() {
    int choice;
    printf("Player %c, enter your move (1-9): ", currentPlayer);
    scanf("%d", &choice);

    int row = (choice - 1) / 3;
    int col = (choice - 1) % 3;

    if (choice < 1 || choice > 9 || board[row][col] == 'X' || board[row][col] == 'O') {
        printf("Invalid move! Try again.\\n");
        makeMove();
    } else {
        board[row][col] = currentPlayer;
    }
}

void switchPlayer() {
    currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
}

int main() {
    initializeBoard();
    printf("Welcome to Tic Tac Toe!\\n");

    while (1) {
        printBoard();
        makeMove();

        if (isWinner()) {
            printBoard();
            printf("Player %c wins!\\n", currentPlayer);
            break;
        }

        if (isDraw()) {
            printBoard();
            printf("It's a draw!\\n");
            break;
        }

        switchPlayer();
    }

    return 0;
}
''';
