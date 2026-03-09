// caesar cipher - shifts each letter by a given amount

String encrypt(String text, int shift) {
  String result = '';

  for (int i = 0; i < text.length; i++) {
    int code = text.codeUnitAt(i);

    // uppercase letters: A=65, Z=90
    // subtract 65 to get 0-25 range, add shift, mod 26 to wrap around, add 65 back
    if (code >= 65 && code <= 90) {
      result += String.fromCharCode((code - 65 + shift) % 26 + 65);
      // same logic for lowercase: a=97, z=122
    } else if (code >= 97 && code <= 122) {
      result += String.fromCharCode((code - 97 + shift) % 26 + 97);
    } else {
      // leave non-letters as they are (spaces, punctuation etc)
      result += text[i];
    }
  }
  return result;
}

// decrypting is just encrypting with the reverse shift
String decrypt(String text, int shift) => encrypt(text, 26 - shift);

void main() {
  String encoded = encrypt("Hello World!", 3);
  print("Encrypted: $encoded");

  String decoded = decrypt(encoded, 3);
  print("Decrypted: $decoded");
}
