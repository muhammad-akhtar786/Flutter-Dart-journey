import 'dart:io';

void main() {
  print("Enter a word, phrase or sentence to check, is it Palindrome? ");
  String? input = stdin.readLineSync()!;
  bool isPalidrome = PalinDrome_Checker(input);
  if (isPalidrome) {
    print("It is a Palindrome.....");
  } else {
    print("It is not a palinDrome....");
  }
}

bool PalinDrome_Checker(String str) {
  String cleanedStr = str.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
  String reversedStr = cleanedStr.split('').reversed.join('');
  return cleanedStr == reversedStr;
}
