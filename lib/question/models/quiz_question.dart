class QuizQuestion {
  const QuizQuestion(this.text, this.options, this.answer);

  final String text;
  final List<String> options;
  final String answer;

  List<String> getShuffledOptions() {
    final shuffledList = List.of(options);
    shuffledList.shuffle();
    return shuffledList;
  }
}
