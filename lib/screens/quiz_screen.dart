import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fl_chart/fl_chart.dart';
import '../widgets/option_card.dart';

class QuizScreen extends StatefulWidget {
  final int timerSeconds;
  final String category, difficulty;
  final VoidCallback onQuit;

  const QuizScreen({
    super.key,
    required this.timerSeconds,
    required this.category,
    required this.difficulty,
    required this.onQuit,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Map<String, dynamic>> _questions = [];
  int _current = 0, _score = 0, _timer = 0;
  String _selectedAnswer = '';
  bool _isAnswered = false, _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchQuestions();
  }

  void _fetchQuestions() async {
    setState(() => _isLoading = true);

    // Step 1: প্রশ্ন অনুযায়ী explanation Map
    Map<String, String> explanations = {
      "What is Flutter?":
          "Flutter is Google’s UI toolkit for building natively compiled applications.",
      "Which planet is known as the Red Planet?":
          "Mars is called the Red Planet due to its reddish appearance.",
      "Who wrote the novel '1984'?":
          "George Orwell wrote '1984', a dystopian novel.",
      // এখানে আরও প্রশ্ন ও explanation যুক্ত করুন
    };

    // Step 2: API Call
    final url = Uri.parse(
      "https://opentdb.com/api.php?amount=10&category=${widget.category}&difficulty=${widget.difficulty}&type=multiple",
    );
    final res = await http.get(url);

    // Step 3: Data Process
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final results = data['results'] as List;
      _questions = results.map((q) {
        List<String> opts = List<String>.from(q['incorrect_answers']);
        opts.add(q['correct_answer']);
        opts.shuffle();
        return {
          'question': q['question'],
          'correct': q['correct_answer'],
          'options': opts,
          'explanation': explanations[q['question']] ?? q['correct_answer'],
        };
      }).toList();
      _startTimer();
    }

    setState(() => _isLoading = false);
  }

  void _startTimer() {
    _timer = widget.timerSeconds;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (_timer > 0 && !_isAnswered) {
        setState(() => _timer--);
        return true;
      } else if (!_isAnswered) {
        _goNext();
        return false;
      }
      return false;
    });
  }

  void _selectAnswer(String answer) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswer = answer;
      _isAnswered = true;
      if (answer == _questions[_current]['correct']) _score++;
    });
    Future.delayed(const Duration(seconds: 2), _goNext);
  }

  void _goNext() {
    if (_current < _questions.length - 1) {
      setState(() {
        _current++;
        _selectedAnswer = '';
        _isAnswered = false;
      });
      _startTimer();
    } else {
      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Result"),
        content: SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(
                  value: _score.toDouble(),
                  color: Colors.green,
                  title: 'Correct',
                ),
                PieChartSectionData(
                  value: (_questions.length - _score).toDouble(),
                  color: Colors.red,
                  title: 'Wrong',
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: widget.onQuit,
            child: const Text("Back to Home"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final q = _questions[_current];
    return Scaffold(
      appBar: AppBar(
        title: Text("Q${_current + 1}/${_questions.length}"),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Text("⏱ $_timer"),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q['question'], style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            ...q['options'].map<Widget>((opt) {
              Color? color;
              if (_isAnswered) {
                if (opt == q['correct'])
                  color = Colors.green;
                else if (opt == _selectedAnswer)
                  color = Colors.red;
              }
              return OptionCard(
                optionText: opt,
                color: color,
                onTap: () => _selectAnswer(opt),
              );
            }).toList(),
            if (_isAnswered)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  "Explanation: ${q['explanation']}",
                  style: const TextStyle(color: Colors.blueGrey),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
