// counts how many times each word appears and sorts by frequency

Map<String, int> wordFrequency(String text) {
  // split on whitespace to get individual words
  List<String> words = text.split(RegExp(r'\s+'));

  Map<String, int> frequency = {};
  for (String word in words) {
    if (word.isEmpty) continue;
    // ?? 0 means if the word isn't in the map yet, start from 0
    frequency[word] = (frequency[word] ?? 0) + 1;
  }

  // sort by value (count) in descending order
  List<MapEntry<String, int>> sorted = frequency.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return Map.fromEntries(sorted);
}

void main() {
  print(wordFrequency("the cat sat on the mat the cat"));
}
