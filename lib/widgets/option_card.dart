import 'package:flutter/material.dart';

class OptionCard extends StatelessWidget {
  final String optionText;
  final Color? color;
  final VoidCallback onTap;

  const OptionCard({
    super.key,
    required this.optionText,
    this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: ListTile(
        title: Text(optionText),
        onTap: onTap,
      ),
    );
  }
}
