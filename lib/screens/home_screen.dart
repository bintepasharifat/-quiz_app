import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onThemeToggle;
  final VoidCallback onStartQuiz;
  final String selectedCategory;
  final ValueChanged<String> onCategoryChange;
  final String selectedDifficulty;
  final ValueChanged<String> onDifficultyChange;
  final int timerValue;
  final ValueChanged<int> onTimerChange;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeToggle,
    required this.onStartQuiz,
    required this.selectedCategory,
    required this.onCategoryChange,
    required this.selectedDifficulty,
    required this.onDifficultyChange,
    required this.timerValue,
    required this.onTimerChange,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Quiz App"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: selectedCategory,
              items: const [
                DropdownMenuItem(value: '18', child: Text("Computer Science")),
                DropdownMenuItem(value: '9', child: Text("General Knowledge")),
                DropdownMenuItem(value: '21', child: Text("Sports")),
              ],
              onChanged: (val) => onCategoryChange(val!),
              decoration: const InputDecoration(labelText: "Select Category"),
            ),
            DropdownButtonFormField(
              value: selectedDifficulty,
              items: const [
                DropdownMenuItem(value: 'easy', child: Text("Easy")),
                DropdownMenuItem(value: 'medium', child: Text("Medium")),
                DropdownMenuItem(value: 'hard', child: Text("Hard")),
              ],
              onChanged: (val) => onDifficultyChange(val!),
              decoration: const InputDecoration(labelText: "Select Difficulty"),
            ),
            Slider(
              value: timerValue.toDouble(),
              min: 5,
              max: 100,
              divisions: 12,
              label: '$timerValue sec',
              onChanged: (val) => onTimerChange(val.toInt()),
            ),
            ElevatedButton(
              onPressed: onStartQuiz,
              child: const Text("Start Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
