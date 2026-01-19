import 'package:flutter/material.dart';
import 'models.dart';
import 'question_text.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswerIndex;
  bool validated = false;
  bool validationResult = false;

  final List<Question> questions = [
    Question(
      question: 'Quelle entreprise développe Flutter ?',
      answers: [
        Answer(text: 'Google', isCorrect: true),
        Answer(text: 'Apple', isCorrect: false),
        Answer(text: 'Microsoft', isCorrect: false),
      ],
    ),
    Question(
      question: 'Quel langage est utilisé avec Flutter ?',
      answers: [
        Answer(text: 'Kotlin', isCorrect: false),
        Answer(text: 'Dart', isCorrect: true),
        Answer(text: 'Swift', isCorrect: false),
      ],
    ),
    Question(
      question: 'Flutter est principalement un SDK pour…',
      answers: [
        Answer(
          text: 'Créer des interfaces UI multiplateformes',
          isCorrect: true,
        ),
        Answer(text: 'Développer uniquement des apps iOS', isCorrect: false),
        Answer(text: 'Construire uniquement des sites web', isCorrect: false),
      ],
    ),
    Question(
      question: 'Quel widget organise des enfants verticalement ?',
      answers: [
        Answer(text: 'Column', isCorrect: true),
        Answer(text: 'Row', isCorrect: false),
        Answer(text: 'Stack', isCorrect: false),
      ],
    ),
    Question(
      question: "Quel est le fichier d'entrée par défaut d'une app Flutter ?",
      answers: [
        Answer(text: 'lib/main.dart', isCorrect: true),
        Answer(text: 'pubspec.yaml', isCorrect: false),
        Answer(
          text: 'android/app/src/main/AndroidManifest.xml',
          isCorrect: false,
        ),
      ],
    ),
    Question(
      question: 'Quel widget affiche un texte simple ?',
      answers: [
        Answer(text: 'Text', isCorrect: true),
        Answer(text: 'Image', isCorrect: false),
        Answer(text: 'Icon', isCorrect: false),
      ],
    ),
    Question(
      question:
          "Quelle commande permet de lancer l'application en mode debug ?",
      answers: [
        Answer(text: 'flutter run', isCorrect: true),
        Answer(text: 'flutter build', isCorrect: false),
        Answer(text: 'flutter doctor', isCorrect: false),
      ],
    ),
    Question(
      question: 'Quel fichier liste les dépendances Flutter ?',
      answers: [
        Answer(text: 'pubspec.yaml', isCorrect: true),
        Answer(text: 'main.dart', isCorrect: false),
        Answer(text: 'build.gradle', isCorrect: false),
      ],
    ),
  ];

  LinearGradient _gradientFor(int index, BuildContext context) {
    final presets = <List<Color>>[
      [const Color(0xFF667eea), const Color(0xFF764ba2)],
      [const Color(0xFF06beb6), const Color(0xFF48b1bf)],
      [const Color(0xFFf093fb), const Color(0xFFF5576C)],
      [const Color(0xFF4facfe), const Color(0xFF00f2fe)],
      [const Color(0xFFfa709a), const Color(0xFFfee140)],
      [
        const Color(0xFF30cfd0),
        const Color(0xFF330867),
      ],
      [const Color(0xFFa8edea), const Color(0xFFfed6e3)],
      [const Color(0xFFff9a56), const Color(0xFFff6a88)],
    ];
    final colors = presets[index % presets.length];
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: colors,
      stops: const [0.0, 1.0],
    );
  }

  void answerQuestion(bool isCorrect) {
    setState(() {
      if (isCorrect) score++;
      currentQuestion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currentQuestion >= questions.length) {
      final total = questions.length;
      final percent = total == 0 ? 0.0 : (score / total);
      final percentText = (percent * 100).round();

      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text('Résultat'),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Container(
          decoration: BoxDecoration(gradient: _gradientFor(total - 1, context)),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 800),
                    tween: Tween(begin: 0.0, end: 1.0),
                    curve: Curves.elasticOut,
                    builder: (context, value, child) {
                      return Transform.scale(scale: value, child: child);
                    },
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                      color: Colors.white.withOpacity(0.95),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 1200),
                              tween: Tween(begin: 0.0, end: 1.0),
                              curve: Curves.bounceOut,
                              builder: (context, value, child) {
                                return Transform.rotate(
                                  angle:
                                      value * 6.28,
                                  child: Opacity(opacity: value, child: child),
                                );
                              },
                              child: Icon(
                                Icons.emoji_events,
                                size: 48,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 600),
                              tween: Tween(begin: 0.0, end: 1.0),
                              curve: Curves.easeOut,
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: Transform.translate(
                                    offset: Offset(0, 20 * (1 - value)),
                                    child: Transform.scale(
                                      scale: 0.8 + (value * 0.2),
                                      child: child,
                                    ),
                                  ),
                                );
                              },
                              child: Text(
                                'Bravo !',
                                style: Theme.of(context).textTheme.headlineMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.5,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 800),
                              tween: Tween(begin: 0.0, end: 1.0),
                              curve: Curves.easeOut,
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: child,
                                );
                              },
                              child: Text(
                                'Voici vos résultats du quiz',
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(height: 20),

                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 1000),
                              tween: Tween(begin: 0.0, end: 1.0),
                              curve: Curves.elasticOut,
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value,
                                  child: child,
                                );
                              },
                              child: Text(
                                '$percentText%',
                                style: Theme.of(context).textTheme.displayLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      letterSpacing: 2,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: TweenAnimationBuilder<double>(
                                duration: const Duration(milliseconds: 1200),
                                tween: Tween(begin: 0.0, end: percent.clamp(0.0, 1.0)),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, child) {
                                  return LinearProgressIndicator(
                                    minHeight: 14,
                                    value: value,
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children: [
                                TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 400),
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  curve: Curves.easeOut,
                                  builder: (context, value, child) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 10 * (1 - value)),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: Chip(
                                    avatar: const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                    ),
                                    label: Text('Bonnes réponses: $score',
                                      style: const TextStyle(fontWeight: FontWeight.w600)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 600),
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  curve: Curves.easeOut,
                                  builder: (context, value, child) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 10 * (1 - value)),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: Chip(
                                    avatar: const Icon(
                                      Icons.cancel,
                                      color: Colors.red,
                                    ),
                                    label: Text('Mauvaises: ${total - score}',
                                      style: const TextStyle(fontWeight: FontWeight.w600)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                TweenAnimationBuilder<double>(
                                  duration: const Duration(milliseconds: 800),
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  curve: Curves.easeOut,
                                  builder: (context, value, child) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 10 * (1 - value)),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: Chip(
                                    avatar: const Icon(Icons.question_answer),
                                    label: Text('Total: $total',
                                      style: const TextStyle(fontWeight: FontWeight.w600)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),
                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 1000),
                              tween: Tween(begin: 0.0, end: 1.0),
                              curve: Curves.easeOut,
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: Transform.scale(
                                    scale: value,
                                    child: child,
                                  ),
                                );
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FilledButton.tonal(
                                    style: FilledButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 32,
                                        vertical: 16,
                                      ),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        currentQuestion = 0;
                                        score = 0;
                                        selectedAnswerIndex = null;
                                        validated = false;
                                        validationResult = false;
                                      });
                                    },
                                    child: const Text(
                                      'Rejouer',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final question = questions[currentQuestion];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(
          gradient: _gradientFor(currentQuestion, context),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TweenAnimationBuilder<double>(
                          key: ValueKey('chip_$currentQuestion'),
                          duration: const Duration(milliseconds: 400),
                          tween: Tween(begin: 0.0, end: 1.0),
                          curve: Curves.elasticOut,
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: value,
                              child: child,
                            );
                          },
                          child: Chip(
                            label: Text(
                              'Question ${currentQuestion + 1} / ${questions.length}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                letterSpacing: 0.5,
                              ),
                            ),
                            backgroundColor: Colors.white.withOpacity(0.9),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TweenAnimationBuilder<double>(
                      key: ValueKey(currentQuestion),
                      duration: const Duration(milliseconds: 500),
                      tween: Tween(begin: 0.0, end: 1.0),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 30 * (1 - value)),
                            child: child,
                          ),
                        );
                      },
                      child: Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        color: Colors.white.withOpacity(0.95),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              QuestionText(questionText: question.question),
                              const SizedBox(height: 20),
                              ...question.answers.asMap().entries.map((entry) {
                                final idx = entry.key;
                                final answer = entry.value;

                                Color? bgColor;
                                if (validated) {
                                  if (selectedAnswerIndex == idx) {
                                    bgColor = validationResult
                                        ? Colors.green
                                        : Colors.red;
                                  } else {
                                    bgColor = Theme.of(
                                      context,
                                    ).colorScheme.surfaceVariant;
                                  }
                                } else {
                                  if (selectedAnswerIndex == idx) {
                                    bgColor = Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer;
                                  }
                                }

                                final fgColor = bgColor != null
                                    ? (ThemeData.estimateBrightnessForColor(
                                                bgColor,
                                              ) ==
                                              Brightness.dark
                                          ? Colors.white
                                          : Colors.black)
                                    : null;

                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  width: double.infinity,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  transform: Matrix4.identity()
                                    ..scale(
                                      selectedAnswerIndex == idx ? 1.05 : 1.0,
                                    ),
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: bgColor,
                                      foregroundColor: fgColor,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                        horizontal: 20,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      elevation: selectedAnswerIndex == idx
                                          ? 8
                                          : 2,
                                    ),
                                    onPressed: validated
                                        ? null
                                        : () {
                                            setState(() {
                                              selectedAnswerIndex = idx;
                                            });
                                          },
                                    child: Text(
                                      answer.text,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: selectedAnswerIndex == idx
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: selectedAnswerIndex != null ? 1.0 : 0.5,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 16,
                          ),
                          elevation: 4,
                        ),
                        onPressed: (selectedAnswerIndex == null || validated)
                            ? null
                            : () {
                                setState(() {
                                  validated = true;
                                  validationResult = question
                                      .answers[selectedAnswerIndex!]
                                      .isCorrect;
                                  if (validationResult) score++;
                                });

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      validationResult
                                          ? 'Bonne réponse !'
                                          : 'Mauvaise réponse.',
                                    ),
                                    backgroundColor: validationResult
                                        ? Colors.green
                                        : Colors.red,
                                    duration: const Duration(milliseconds: 800),
                                  ),
                                );

                                Future.delayed(
                                  const Duration(milliseconds: 900),
                                  () {
                                    if (mounted) {
                                      setState(() {
                                        currentQuestion++;
                                        selectedAnswerIndex = null;
                                        validated = false;
                                      });
                                    }
                                  },
                                );
                              },
                        child: const Text(
                          'Suivant',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
