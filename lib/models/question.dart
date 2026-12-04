class Question {
  const Question({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.fact,
  });

  final int id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String fact;
}
