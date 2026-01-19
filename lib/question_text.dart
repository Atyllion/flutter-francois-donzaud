import 'package:flutter/material.dart';

class QuestionText extends StatelessWidget {
  final String questionText;

  const QuestionText({super.key, required this.questionText});

  @override
  Widget build(BuildContext context) {
    final style =
        Theme.of(context).textTheme.titleMedium?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ) ??
        const TextStyle(fontSize: 20, fontWeight: FontWeight.w600);
    return Text(questionText, style: style, textAlign: TextAlign.center);
  }
}
