// calculates min, max, sum, average, count from a list of numbers

Map<String, double> listStats(List<int> numbers) {
  // if list is empty just return zeros
  if (numbers.isEmpty) {
    return {"min": 0, "max": 0, "sum": 0, "average": 0, "count": 0};
  }
  double sum = numbers.reduce((a, b) => a + b).toDouble();
  double count = numbers.length.toDouble();
  // toStringAsFixed rounds to 2 decimal places, then parse back to double
  double average = double.parse((sum / count).toStringAsFixed(2));

  // sort a copy so we can grab first and last for min/max
  List<int> sorted = List.from(numbers)..sort();
  double min = sorted.first.toDouble();
  double max = sorted.last.toDouble();

  return {
    "min": min,
    "max": max,
    "sum": sum,
    "average": average,
    "count": count,
  };
}

void main() {
  print(listStats([4, 7, 2, 9, 1, 5]));
  print(listStats([]));
}
