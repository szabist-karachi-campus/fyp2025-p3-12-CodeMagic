import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  _TicTacToeScreenState createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List _questions = []; // Store all questions (MCQs + True/False)
  int _currentIndex = 0; // Current question index
  int _score = 0; // User's score
  bool _isLoading = true; // Loading state
  final Map<int, String> _selectedAnswers = {}; // Store selected answers

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    try {
      final mcqResponse =
          await http.get(Uri.parse('http://192.168.18.160:3000/questions2'));
      final tfResponse =
          await http.get(Uri.parse('http://192.168.18.160:3000/truefalse'));

      if (mcqResponse.statusCode == 200 && tfResponse.statusCode == 200) {
        setState(() {
          final mcqs = json.decode(mcqResponse.body);
          final trueFalseQuestions = json.decode(tfResponse.body);
          _questions = [...mcqs, ...trueFalseQuestions];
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
    if (_questions[_currentIndex]['answer'].toString().toLowerCase() ==
        selectedAnswer.toLowerCase()) {
      _score++;
    }
    setState(() {
      _selectedAnswers[_currentIndex] = selectedAnswer;
      _currentIndex++;
    });
  }

  void _goToPreviousQuestion() {
    setState(() {
      if (_currentIndex > 0) _currentIndex--;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text(
            'Tic Tac Toe Project',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_currentIndex >= _questions.length) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Tic Tac Toe Project',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Quiz Completed!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text('Your Score: $_score/${_questions.length}',
                  style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _currentIndex = 0;
                    _score = 0;
                    _selectedAnswers.clear();
                  });
                },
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
                    "Restart Quiz",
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
      );
    }

    final currentQuestion = _questions[_currentIndex];
    final isTrueFalse = currentQuestion['options'] == null;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tic Tac Toe Project',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tic Tac Toe Code in C',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  _cCode,
                  style: TextStyle(fontFamily: 'monospace', fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            Text(
              currentQuestion['question'],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (isTrueFalse) ...[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedAnswers[_currentIndex] == 'true'
                      ? const Color.fromRGBO(0, 11, 88, 1)
                      : Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => _checkAnswer('true'),
                child: const Text('True'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedAnswers[_currentIndex] == 'false'
                      ? const Color.fromRGBO(0, 11, 88, 1)
                      : Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => _checkAnswer('false'),
                child: const Text('False'),
              ),
            ] else ...[
              ...currentQuestion['options'].map<Widget>((option) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedAnswers[_currentIndex] == option
                        ? const Color.fromRGBO(0, 11, 88, 1)
                        : Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => _checkAnswer(option),
                  child: Text(option),
                );
              }).toList(),
            ],
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentIndex > 0)
                  ElevatedButton(
                    onPressed: _goToPreviousQuestion,
                    child: const Text('Previous'),
                  ),
                ElevatedButton(
                  onPressed: _currentIndex < _questions.length - 1
                      ? () => _checkAnswer('')
                      : null,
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
    printf("\n");
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            printf(" %c ", board[i][j]);
            if (j < 2) printf("|");
        }
        printf("\n");
        if (i < 2) printf("---|---|---\n");
    }
    printf("\n");
}

int isWinner() {
    // Check rows and columns
    for (int i = 0; i < 3; i++) {
        if (board[i][0] == board[i][1] && board[i][1] == board[i][2]) return 1;
        if (board[0][i] == board[1][i] && board[1][i] == board[2][i]) return 1;
    }
    // Check diagonals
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
        printf("Invalid move! Try again.\n");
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
    printf("Welcome to Tic Tac Toe!\n");

    while (1) {
        printBoard();
        makeMove();

        if (isWinner()) {
            printBoard();
            printf("Player %c wins!\n", currentPlayer);
            break;
        }

        if (isDraw()) {
            printBoard();
            printf("It's a draw!\n");
            break;
        }

        switchPlayer();
    }

    return 0;
}

// C code here...
''';
