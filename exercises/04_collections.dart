// list, map, set operations and functional methods

void main() {
  // basic list add/remove
  List<String> fruits = ["apple", "orange", "banana"];

  fruits.add("mango");
  fruits.remove("orange");
  fruits.removeAt(0); // removes by index
  print(fruits);

  // where is like filter - gives back elements that match the condition
  List<int> numbers = [1, 7, 20, 55, 109];
  var big = numbers.where((n) => n > 50);
  print(big);

  // map transforms each element
  List<int> nums = [1, 2, 3, 4];
  var squares = nums.map((n) => n * n);
  print(squares);

  // reduce squishes the whole list into one value
  List<int> nums2 = [2, 4, 6, 8];
  var total = nums2.reduce((a, b) => a + b);
  print(total);

  // fold is like reduce but you pick the starting value (10 here)
  int total2 = nums2.fold(10, (a, b) => a + b);
  print(total2);

  // any = true if at least one element matches
  List<int> nums3 = [1, 13, 3, 5];
  print(nums2.any((n) => n % 2 == 0));
  print(nums3.any((n) => n % 2 == 0));

  // every = true only if ALL elements match
  print(nums2.every((n) => n < 10));
  print(nums3.every((n) => n < 10));

  // sort modifies the list in place
  List<int> nums4 = [7, 1, 0, 12];
  nums4.sort();
  print(nums4);

  // spread operator merges two lists into one
  List<int> a = [1, 2, 3];
  List<int> b = [4, 5, 6];
  var combined = [...a, ...b];
  print(combined);
}
