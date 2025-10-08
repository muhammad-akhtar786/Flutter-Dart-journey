import 'dart:io';

void main() {
  print("------ Fibonacci Sequence -------");
  int a = 0, b = 1, n = 10, nextTerm;
  print(a);
  print(b);

  for (int i = 0; i < n; i++) {
    nextTerm = a + b;
    a = b;
    b = nextTerm;

    print(nextTerm);
  }
}
