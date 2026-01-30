import 'package:bai1/bai1.dart' as bai2;
void main(List<String> arguments) {
  final n = bai2.readPositiveIntGreaterThan10();
  int digitCount = 0;
  int sumDigits = 0;
  bool hasOddDigit = false;

  int x = n;
  while (x > 0) {
    final digit = x % 10;
    digitCount++;
    sumDigits += digit;
    if (digit.isOdd) hasOddDigit = true;
    x ~/= 10;
  }

  print('--- KET QUA ---');
  print('So vua nhap: $n');
  print('a) So co $digitCount chu so');
  print('b) Tong cac chu so: $sumDigits');
  print('c) Co chua chu so le? ${hasOddDigit ? "CO" : "KHONG"}');
}