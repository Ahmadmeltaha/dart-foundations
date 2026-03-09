// palindrome checker - ignores spaces, punctuation and case

bool isPalindrome(String text) {
  // strip everything that isn't a letter or number, then lowercase
  String cleaned = text.replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toLowerCase();
  // reverse the string and compare
  String reversed = cleaned.split('').reversed.join('');
  return cleaned == reversed;
}

void main() {
  print(isPalindrome("A man, a plan, a canal, Panama")); // true
  print(isPalindrome("Hello World!")); // false
}
