import 'package:flutter/material.dart';
import 'package:quiz_app/screens/quiz_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  bool _isDark = false;
  bool _quizStarted = false;
  int _timerValue = 15;
  String _selectedCategory = '18';
  String _selectedDifficulty = 'medium';

  void startQuiz() {
    setState(() {
      _quizStarted = true;
    });
  }

  void quitQuiz() {
    setState(() {
      _quizStarted = false;
    });
  }

  void toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  void setCategory(String val) {
    setState(() {
      _selectedCategory = val;
    });
  }

  void setDifficulty(String val) {
    setState(() {
      _selectedDifficulty = val;
    });
  }

  void setTimer(int val) {
    setState(() {
      _timerValue = val;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      darkTheme: ThemeData.dark(),
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: _quizStarted
          ? QuizScreen(
              timerSeconds: _timerValue,
              category: _selectedCategory,
              difficulty: _selectedDifficulty,
              onQuit: quitQuiz,
            )
          : HomeScreen(
              isDark: _isDark,
              onThemeToggle: toggleTheme,
              onStartQuiz: startQuiz,
              selectedCategory: _selectedCategory,
              onCategoryChange: setCategory,
              selectedDifficulty: _selectedDifficulty,
              onDifficultyChange: setDifficulty,
              timerValue: _timerValue,
              onTimerChange: setTimer,
            ),
    );
  }
}
